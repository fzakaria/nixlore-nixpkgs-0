From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: clean up Darwin patches
Date: Fri, 26 Jun 2026 07:23:35 +0000
Message-ID: <519065.rc3479804596@nixpkgs.nixlore.dev>
In-Reply-To: <519065.rc3328044406@nixpkgs.nixlore.dev>
References: <519065@nixpkgs.nixlore.dev> <519065.rc3328044406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519065#discussion_r3479804596
X-GitHub-Login: emilazy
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

The patches are relevant for cross‐compiling to Darwin (and shouldn’t be relevant for cross‐compiling to other platforms from Darwin, I think).
