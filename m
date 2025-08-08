From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Fri, 08 Aug 2025 18:10:43 +0000
Message-ID: <431477.rc2263716577@nixpkgs.nixlore.dev>
In-Reply-To: <431477.rc2257546725@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev> <431477.rc2257546725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#discussion_r2263716577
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

I think there may be a cyclic dependency here, like compiler-rt depends on libxcrypt which depends on compiler-rt again.

The error `cannot open crtbeginS.o: No such file or directory` points to it requiring a CRT, which on an LLVM-based platform is provided by compiler-rt.

Though that check could be bounded by the dependency of libxcrypt (i.e. host platform uses glibc), instead of "not Android".

I can't get musl+LLVM working due to https://github.com/NixOS/nixpkgs/issues/431439 so I won't be able to test runtime functionality, but `pkgsStatic.pkgsLLVM.llvmPackages.compiler-rt` builds fine with `clangNoCompilerRtWithLibc`.
