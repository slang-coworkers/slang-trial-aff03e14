// Reflection JSON should report `threadGroupSize` for mesh and amplification
// entry points, not only for compute. All three stages declare their workgroup
// size with [numthreads], and a host needs that size to dispatch them (for
// example `threadsPerMeshThreadgroup` on Metal, which Metal itself does not
// report back when the size came from the shader attribute).

//TEST:REFLECTION:-stage mesh -entry meshMain -target spirv -no-codegen
//TEST:REFLECTION:-stage amplification -entry amplMain -target spirv -no-codegen

struct Vertex
{
    float4 position : SV_Position;
};

[shader("mesh")]
[numthreads(32, 2, 1)]
[outputtopology("triangle")]
void meshMain(out vertices Vertex verts[3], out indices uint3 tris[1])
{
    SetMeshOutputCounts(3, 1);
}

[shader("amplification")]
[numthreads(4, 1, 3)]
void amplMain()
{
}
