From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: remove upstreamed disabling of tests
Date: Fri, 19 Dec 2025 12:46:16 +0000
Message-ID: <471870.c3674955713@nixpkgs.nixlore.dev>
In-Reply-To: <471870@nixpkgs.nixlore.dev>
References: <471870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471870#issuecomment-3674955713
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I can build ISPC on `x86_64-darwin` using Rosetta on `aarch64-darwin`.

`rbdoom-3-bfg` has been broken on `x86_64-darwin` for a while ([see Hydra build](https://hydra.nixos.org/build/314523594)).

`meshlab` failed because I’m using `sandbox = true`, while Qt applications require `sandbox = relaxed`. It should work with that setting, but I haven’t tested it due to Rosetta’s poor performance.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471870`
Commit: `7f2f0b9fcbb0ec5430335ad42a6fc87f24bde4b8`

---
### `x86_64-darwin`

  :x: 10 packages failed to build:

- f3d
- meshlab
- openusd
- python312Packages.f3d
- python312Packages.openusd
- python312Packages.pymeshlab
- python313Packages.f3d
- python313Packages.openusd
- python313Packages.pymeshlab
- rbdoom-3-bfg

  :white_check_mark: 3 packages built:

- embree
- ispc
- openimagedenoise

---

Error logs: `x86_64-darwin`

rbdoom-3-bfg
<pre>[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Pluecker.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Plane.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Quat.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Polynomial.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Rotation.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Simd.cpp.o
1 warning generated.
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Simd_Generic.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Simd_SSE.cpp.o
[ 15%] Linking CXX static library libnvrhi_vk.a
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/VecX.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Vector.cpp.o
[ 15%] Built target nvrhi_vk
[ 16%] Building CXX object idlib/CMakeFiles/idlib.dir/sys/sys_assert.cpp.o
[ 16%] Building CXX object idlib/CMakeFiles/idlib.dir/sys/posix/posix_thread.cpp.o
[ 16%] Linking CXX static library libidlib.a
/nix/store/fvj17s7clsf2n4rhyq0qqcrqhzybdqrz-clang-wrapper-21.1.2/bin/ranlib: file: libidlib.a(precompiled.cpp.o) has no symbols
/nix/store/fvj17s7clsf2n4rhyq0qqcrqhzybdqrz-clang-wrapper-21.1.2/bin/ranlib: file: libidlib.a(DrawVert.cpp.o) has no symbols
[ 16%] Built target idlib
make: *** [Makefile:136: all] Error 2</pre>
