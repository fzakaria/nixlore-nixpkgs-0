From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: build from source on aarch64-darwin
Date: Fri, 19 Sep 2025 20:22:21 +0000
Message-ID: <444056.c3313709248@nixpkgs.nixlore.dev>
In-Reply-To: <444056@nixpkgs.nixlore.dev>
References: <444056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444056#issuecomment-3313709248
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The BLAS issue ended up being quite the rabbit hole; first of all, in my experimentation the resulting libopenblas didn't always work when compiled without `DYNAMIC_ARCH=1`; I'm kind of cargo culting this based on my testing (see below), so if there's a compelling reason to remove it I can.

But even with a properly functioning libopenblas64_, LBT's autodetection will fail because it will detect an LP64 version of `isamax`: the culprit is a transitive dependency on the Apple Accelerate framework (my guess is it has to do with the dyld shared cache):
```zig
const std = @import("std");
const c = @cImport({
    @cInclude("dlfcn.h");
});

pub fn main() !void {
    // or libgfortran, libquadmath, libintl, etc...
    const handle = std.c.dlopen("libopenblas64_.dylib", .{ .NOW = true, .LOCAL = true });
    const isamax_addr = std.c.dlsym(handle.?, "isamax_").?;
    const isamax: *fn (*i64, [*]f32, *i64) callconv(.C) i64 = @alignCast(@ptrCast(isamax_addr));

    const n: i64 = @bitCast(@as(u64, 0xffffffff00000003));
    const X = [3]f32{ 1.0, 2.0, 1.0 };
    const incx: i64 = 1;

    var max_idx = isamax(@constCast(&n), @constCast(@ptrCast(&X)), @constCast(&incx));
    max_idx &= 0xffffffff;

    std.debug.print("max_idx: {} (0 means ILP64, 2 means LP64)\n", .{max_idx});

    var info: c.Dl_info = undefined;
    _ = c.dladdr(isamax_addr, &info);
    std.debug.print("info: {s}\n", .{info.dli_fname});
}
```
```
max_idx: 2 (0 means ILP64, 2 means LP64)
info: /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libBLAS.dylib
```
The version of libgfortran in julia-bin doesn't have libintl as a shared dependency—I think it's possible to use a separate version of gfortran in the Julia derivation, but that seems like a hack.
Instead I patched `__init__` in stdlib/LinearAlgebra/src/LinearAlgebra.jl to use a suffix hint on aarch64-darwin, which lets the LBT's autodetection find the correct ILP64 method.
