From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Wed, 06 Aug 2025 18:47:54 +0000
Message-ID: <431477.c3161222645@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#issuecomment-3161222645
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could someone test these changes with aarch64-android-prebuilt?

Seems to me that compared to before this PR
- `pkgsCross.aarch64-android-prebuilt.llvmPackages.compiler-rt-libc` no longer errors
- `pkgsCross.aarch64-android-prebuilt.llvmPackages.compiler-rt-no-libc` has the same build error
```
$ uname -m -o
x86_64 GNU/Linux

$ git rev-parse HEAD
f1d34ce00348bc7a5e4f5bf518faaff5a74d9da8

$ nix-build -A pkgsCross.aarch64-android.llvmPackages.compiler-rt-libc
/nix/store/jhks73rnhzxbzw7myffkn4p7v6sq82zf-compiler-rt-libc-aarch64-unknown-linux-android-19.1.7

$ nix-build -A pkgsCross.aarch64-android.llvmPackages.compiler-rt-no-libc
/nix/store/s01wwciaqlxhb2ypfnna4zy8rhlcays3-compiler-rt-aarch64-unknown-linux-android-19.1.7

$ nix-build -A pkgsCross.aarch64-android-prebuilt.llvmPackages.compiler-rt-libc
/nix/store/90nz8arrnpnaqh2lwhna5bhq14xq633c-compiler-rt-libc-aarch64-unknown-linux-android-19.1.7

$ nix-build -A pkgsCross.aarch64-android-prebuilt.llvmPackages.compiler-rt-no-libc  
<bunch of cmake output>

-- Performing Test COMPILER_RT_HAS_ASM_LSE
-- Performing Test COMPILER_RT_HAS_ASM_LSE - Success
-- Performing Test COMPILER_RT_HAS_AARCH64_SME
-- Performing Test COMPILER_RT_HAS_AARCH64_SME - Success
-- Builtin supported architectures: 
CMake Warning at lib/builtins/CMakeLists.txt:586 (message):
  AArch64 SME ABI routines require '-fno-builtin'


-- AArch64 SME ABI routines disabled
-- Configuring done (16.6s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_NAME_DIR
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/compiler-rt-src-19.1.7/compiler-rt/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j16
ninja: no work to do.
Running phase: installPhase
install flags: -j16 install
[0/1] Install the project...
-- Install configuration: "Release"
Running phase: fixupPhase
find: '/nix/store/l6cbpf9p5cafc1rbvmgj1j255h3jxjl0-compiler-rt-aarch64-unknown-linux-android-19.1.7-dev': No such file or directory
error: builder for '/nix/store/i4dns9zvljv1jnmd26ah22m0jxfcs4sb-compiler-rt-aarch64-unknown-linux-android-19.1.7.drv' failed to produce output path for output 'out' at '/nix/store/i4dns9zvljv1jnmd26ah22m0jxfcs4sb-compiler-rt-aarch64-unknown-linux-android-19.1.7.drv.chroot/root/nix/store/0dnmch2af4i524c7yp9asahd3qgg59c8-compiler-rt-aarch64-unknown-linux-android-19.1.7'
```
