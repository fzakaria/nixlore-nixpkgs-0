From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Fri, 08 Aug 2025 17:36:36 +0000
Message-ID: <431477.rc2263654078@nixpkgs.nixlore.dev>
In-Reply-To: <431477.rc2257546725@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev> <431477.rc2257546725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#discussion_r2263654078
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

`libxcrypt` from `pkgsLLVM.llvmPackages.compiler-rt`'s closure fails with `configure: error: C compiler cannot create executables`. Here's a snippet from `config-log`:
```
x86_64-unknown-linux-gnu-ld: error: cannot open crtbeginS.o: No such file or directory
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc_s
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc
x86_64-unknown-linux-gnu-ld: error: unable to find library -lgcc_s
x86_64-unknown-linux-gnu-ld: error: cannot open crtendS.o: No such file or directory
```
