From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: clean up Darwin patches
Date: Sat, 30 May 2026 04:18:08 +0000
Message-ID: <519065.rc3328044406@nixpkgs.nixlore.dev>
In-Reply-To: <519065.patch.aa88a8b5dd14@nixpkgs.nixlore.dev>
References: <519065@nixpkgs.nixlore.dev> <519065.patch.aa88a8b5dd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519065#discussion_r3328044406
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -152,39 +131,41 @@ optionals noSysDirs (
>  # Here we apply patches by Iains (https://github.com/iains)
>  # GitHub's "compare" API produces unstable diffs, so we resort to reusing
>  # diffs from the Homebrew repo.
> -++ optionals canApplyIainsDarwinPatches (
> +++ optionals stdenv.targetPlatform.isDarwin (

Is there a reason this is `stdenv.targetPlatform` and not `stdenv.hostPlatform`, like applying the other patches are above?
