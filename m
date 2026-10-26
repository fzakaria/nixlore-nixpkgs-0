From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-npu-driver: fix validation driver discovery
Date: Mon, 26 Oct 2026 19:32:58 +0000
Message-ID: <579299.rc4381600600@nixpkgs.nixlore.dev>
In-Reply-To: <579299.rc4380062361@nixpkgs.nixlore.dev>
References: <579299@nixpkgs.nixlore.dev> <579299.rc4380062361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579299#discussion_r4381600600
X-GitHub-Login: Skyb0rg007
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

> libze_loader.so picks the one from /run/opengl-driver/lib by default.

Are you sure? This isn't true for me

```console
$ strace -o log.txt ./result-validation/bin/npu-umd-test --config none
Test version npu-linux-driver-dev-1.38.0.dev-0 on NixOS 26.11 (Zokor) (7.3.0)
[==========] Running 342 tests from 57 test suites.
[----------] Global test environment set-up.
/build/source/validation/umd-test/testenv.hpp:104: Failure
Expected equality of these values:
  zeInitDrivers(&drvCount, nullptr, &initDriverDesc)
    Which is: ZE_RESULT_ERROR_UNINITIALIZED (0x78000001)
  ZE_RESULT_SUCCESS
    Which is: ZE_RESULT_SUCCESS (0x0)

$ rg '/run/opengl-driver/lib' log.txt 
69:openat(AT_FDCWD, "/run/opengl-driver/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
70:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/glibc-hwcaps/x86-64-v3/", 0x7fff94a1b800, 0) = -1 ENOENT (No such file or directory)
71:openat(AT_FDCWD, "/run/opengl-driver/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
72:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/glibc-hwcaps/x86-64-v2/", 0x7fff94a1b800, 0) = -1 ENOENT (No such file or directory)
73:openat(AT_FDCWD, "/run/opengl-driver/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
74:newfstatat(AT_FDCWD, "/run/opengl-driver/lib/", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0

$ ls /run/opengl-driver/lib/libze_intel_npu.so
/run/opengl-driver/lib/libze_intel_npu.so
```
