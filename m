From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Wed, 06 Aug 2025 15:21:59 +0000
Message-ID: <431477.rc2257546725@nixpkgs.nixlore.dev>
In-Reply-To: <431477.patch.462b7326d13e@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev> <431477.patch.462b7326d13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#discussion_r2257546725
X-GitHub-Login: alyssais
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

Rebuilds are fine. They happen once, but code contortions to avoid rebuilds tend to stick around for a long time.

(If you're really in a hurry, we can merge rebuild avoidance to master as long as you promise to follow up on staging as soon as the changes are merged into it to drop the extra conditionals.)
