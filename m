From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Fri, 08 Aug 2025 18:07:17 +0000
Message-ID: <431477.rc2263709691@nixpkgs.nixlore.dev>
In-Reply-To: <431477.rc2263698503@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev> <431477.rc2263698503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#discussion_r2263709691
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -512,7 +514,13 @@ let
> [...]
>                else if args.stdenv.hostPlatform.useLLVM or false then
> -                overrideCC args.stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
> +                if args.stdenv.hostPlatform.isAndroid then
> +                  # compiler-rt-no-libc isn't needed for compiler-rt-libc's build on Android
> +                  overrideCC args.stdenv buildLlvmTools.clangNoCompilerRtWithLibc
> +                else
> +                  # `libxcrypt` fails to build without compiler-rt
> +                  # See: https://github.com/NixOS/nixpkgs/pull/431477#discussion_r2263654078

Not fully. I'll explain what I think it is in that thread.
