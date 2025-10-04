From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Sat, 04 Oct 2025 16:22:50 +0000
Message-ID: <431477.rc2404076423@nixpkgs.nixlore.dev>
In-Reply-To: <431477.rc2257546725@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev> <431477.rc2257546725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#discussion_r2404076423
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -512,7 +514,14 @@ let
> [...]
> -                overrideCC args.stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
> +                if args.stdenv.hostPlatform.isAndroid then
> +                  # There's a hacky approach to build compiler-rt-no-libc on
> +                  # aarch64-android, but libunwind fails.
> +                  # But these aren't required for compiler-rt-libc's build, so let's skip them.
> +                  overrideCC args.stdenv buildLlvmTools.clangNoCompilerRtWithLibc
> +                else
> +                  # TODO: make this not use compiler-rt-no-libc either? will cause rebuilds.

With that change, the x86_64-linux build of `pkgsLLVM.llvmPackages.compiler-rt` using `clangNoCompilerRtWithLibc` errors with this:
```
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB - Failed
-- Looking for __atomic_fetch_add_4 in atomic
-- Looking for __atomic_fetch_add_4 in atomic - found
-- Performing Test HAVE_CXX_ATOMICS_WITH_LIB
-- Performing Test HAVE_CXX_ATOMICS_WITH_LIB - Failed
CMake Error at /nix/store/9r43znl0msv0nrp2sl8h0wjilncrxr4m-llvm-19.1.7-dev/lib/cmake/llvm/CheckAtomic.cmake:56 (message):
  Host compiler must support std::atomic!
Call Stack (most recent call first):
  lib/scudo/standalone/CMakeLists.txt:4 (include)


-- Configuring incomplete, errors occurred!
```

Uhh. No idea how to get past this. Or maybe the idea wasn't to convert non-Android to use `clangNoCompilerRtWithLibc`?
