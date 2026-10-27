From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-npu-driver: fix validation driver discovery
Date: Tue, 27 Oct 2026 03:52:27 +0000
Message-ID: <579299.rc4384913771@nixpkgs.nixlore.dev>
In-Reply-To: <579299.rc4380062361@nixpkgs.nixlore.dev>
References: <579299@nixpkgs.nixlore.dev> <579299.rc4380062361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579299#discussion_r4384913771
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -73,6 +75,12 @@ stdenv.mkDerivation rec {
>      cmake --install . --component fw-npu
>    '';
>  
> +  postFixup = ''
> +    for binary in "$validation"/bin/*; do
> +      wrapProgram "$binary" --prefix LD_LIBRARY_PATH : "$out/lib"

Here is what I know how level-zero finds the driver:
- for /run/opengl-driver/lib we have a patch: https://github.com/NixOS/nixpkgs/blob/4c1d65855ff0c08d01b13abf7b1e09c8b1af10d0/pkgs/by-name/le/level-zero/search-run-opengl-driver.patch#L8
- file names: https://github.com/oneapi-src/level-zero/blob/d3b3efbdaa27a0aef9a9812cc8fa4260557c1e7c/source/loader/linux/driver_discovery_lin.cpp#L125

I have got a different result than yours.

file: without-postFixup.nix
```nix
with import ./. {};
  (intel-npu-driver.overrideAttrs { postFixup = ""; }).validation
```
```
$ nix build --file without-postFixup.nix
$ patchelf --print-rpath $(realpath result-validation/bin/npu-umd-test)
/nix/store/2r51id3m6iza66775mrrs9vg9h1m5l6c-level-zero-1.32.0/lib:/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib:/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib
```
```
$ strace -o log.txt result-validation/bin/npu-umd-test --config none
Test version npu-linux-driver-dev-1.38.0.dev-0 on NixOS 26.05 (Yarara) (7.1.3)
[==========] Running 342 tests from 57 test suites.
[----------] Global test environment set-up.
NPU_LOG: *ERROR* [vcl_symbols.hpp:65] Failed to load driver compiler:
dlopen: libnpu_driver_compiler.so, error: libnpu_driver_compiler.so: cannot open shared object file: No such file or directory
NPU_LOG: *ERROR* [ze_driver.cpp:300] Driver Function Extension with ZE_extension_context_npu name does not exist
/build/source/validation/umd-test/testenv.hpp:180: Failure
Expected equality of these values:
  zeDriverGetExtensionFunctionAddress(zeDriver, "ZE_extension_context_npu", reinterpret_cast<void **>(&zeContextDDITableExt))
    Which is: ZE_RESULT_ERROR_INVALID_ARGUMENT (0x78000004)
  ZE_RESULT_SUCCESS
    Which is: ZE_RESULT_SUCCESS (0x0)

$ rg "/run/opengl-driver/lib" log.txt
80:openat(AT_FDCWD, "/run/opengl-driver/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
81:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/glibc-hwcaps/x86-64-v3/", 0x7ffc7e64dc60, 0) = -1 ENOENT (No such file or directory)
82:openat(AT_FDCWD, "/run/opengl-driver/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
83:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/glibc-hwcaps/x86-64-v2/", 0x7ffc7e64dc60, 0) = -1 ENOENT (No such file or directory)
84:openat(AT_FDCWD, "/run/opengl-driver/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
85:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
132:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/libze_intel_gpu.so.1", 0x7ffc7e64de70, 0) = -1 ENOENT (No such file or directory)
150:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/libze_intel_gpu_legacy1.so.1", 0x7ffc7e64de70, 0) = -1 ENOENT (No such file or directory)
168:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/libze_intel_vpu.so.1", 0x7ffc7e64de70, 0) = -1 ENOENT (No such file or directory)
186:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/libze_intel_npu.so.1", {st_mode=S_IFREG|0555, st_size=2129112, ...}, 0) = 0
187:access("/run/opengl-driver/lib/libze_intel_npu.so.1", R_OK) = 0
189:openat(AT_FDCWD, "/run/opengl-driver/lib/libze_intel_npu.so.1", O_RDONLY|O_CLOEXEC) = 3
199:openat(AT_FDCWD, "/run/opengl-driver/lib/libze_tracing_layer.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
