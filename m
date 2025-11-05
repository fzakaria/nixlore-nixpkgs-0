From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: unbreak on darwin
Date: Wed, 05 Nov 2025 13:53:12 +0000
Message-ID: <458797.c3491342889@nixpkgs.nixlore.dev>
In-Reply-To: <458797@nixpkgs.nixlore.dev>
References: <458797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458797#issuecomment-3491342889
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458797`
Commit: [`699551b88170f4fd0c10ed8b7e957198094a7a48`](https://github.com/NixOS/nixpkgs/commit/699551b88170f4fd0c10ed8b7e957198094a7a48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/699551b88170f4fd0c10ed8b7e957198094a7a48..pull/458797/head))
Merge: [`fa80d6f8251a5581ebcdfa00cbb706fa7f673657`](https://github.com/NixOS/nixpkgs/commit/fa80d6f8251a5581ebcdfa00cbb706fa7f673657)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19101402300

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- embree
- f3d
- ispc
- meshlab
- openimagedenoise
- openusd
- python312Packages.f3d
- python312Packages.openusd
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.f3d
- python313Packages.openusd
- rbdoom-3-bfg

---

Error logs: `x86_64-darwin`

ispc
<pre>PASSRATE (1565/1567) = 99%

1565 / 1576 tests PASSED
2 / 1576 tests FAILED compilation
	./tests/func-tests/round-float16-uniform.ispc
	./tests/func-tests/round-float16-varying.ispc
0 / 1576 tests FAILED execution
9 / 1576 tests SKIPPED
	./tests/func-tests/select-short-vec-func.ispc
	./tests/func-tests/transcendentals-10-0.ispc
	./tests/func-tests/transcendentals-sincos-uniform-float16.ispc
	./tests/func-tests/transcendentals-sincos-uniform.ispc
	./tests/func-tests/transcendentals-sincos-varying-float16.ispc
	./tests/func-tests/transcendentals-sincos-varying.ispc
	./tests/func-tests/xe-task-count.ispc
	./tests/func-tests/xe-task-index-1.ispc
	./tests/func-tests/xe-task-index.ispc
NEW COMPFAILS:
	./tests/func-tests/round-float16-uniform.ispc
	./tests/func-tests/round-float16-varying.ispc</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- f3d
- meshlab
- openusd
- python312Packages.f3d
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.f3d
- rbdoom-3-bfg

  :white_check_mark: 5 packages built:

- embree
- ispc
- openimagedenoise
- python312Packages.openusd
- python313Packages.openusd

---

Error logs: `aarch64-darwin`

meshlab
<pre>patching file src/external/levmar.cmake
patching file src/external/lib3mf.cmake
patching file src/external/libigl.cmake
patching file src/external/nexus.cmake
patching file src/CMakeLists.txt
patching file src/Config.cmake.in
patching file src/common/CMakeLists.txt
patching file src/meshlabplugins/io_base/CMakeLists.txt
applying patch /nix/store/cr374x9wf7qpfvwkjddf8kpjrmjcc2dh-no-plist.patch
can&#x27;t find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- src/meshlab/CMakeLists.txt.orig	2025-10-05 23:04:12.786192073 +0200
|+++ src/meshlab/CMakeLists.txt	2025-10-05 23:04:16.379256637 +0200
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored</pre>

rbdoom-3-bfg
<pre>[ 13%] Building CXX object extern/nvrhi/CMakeFiles/nvrhi_vk.dir/src/vulkan/vulkan-shader.cpp.o
[ 13%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Polynomial.cpp.o
[ 13%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Quat.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Rotation.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Simd.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Simd_Generic.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Simd_SSE.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/VecX.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Vector.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/sys/sys_assert.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/sys/posix/posix_thread.cpp.o
[ 15%] Building CXX object extern/nvrhi/CMakeFiles/nvrhi_vk.dir/src/vulkan/vulkan-staging-texture.cpp.o
[ 16%] Building CXX object extern/nvrhi/CMakeFiles/nvrhi_vk.dir/src/vulkan/vulkan-state-tracking.cpp.o
[ 16%] Linking CXX static library libidlib.a
[ 16%] Built target idlib
[ 16%] Building CXX object extern/nvrhi/CMakeFiles/nvrhi_vk.dir/src/vulkan/vulkan-texture.cpp.o
[ 16%] Building CXX object extern/nvrhi/CMakeFiles/nvrhi_vk.dir/src/vulkan/vulkan-upload.cpp.o
[ 16%] Linking CXX static library libnvrhi_vk.a
[ 16%] Built target nvrhi_vk
make: *** [Makefile:136: all] Error 2</pre>
