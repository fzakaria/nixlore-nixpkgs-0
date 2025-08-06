From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Wed, 06 Aug 2025 17:57:44 +0000
Message-ID: <431477.rc2257898129@nixpkgs.nixlore.dev>
In-Reply-To: <431477.rc2257546725@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev> <431477.rc2257546725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#discussion_r2257898129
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

I'm not sure if it works, it'd need additional testing, but I do agree with you.
