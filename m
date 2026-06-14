From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AriaNg: fix build failure
Date: Sun, 14 Jun 2026 22:36:18 +0000
Message-ID: <529998.rc3410367676@nixpkgs.nixlore.dev>
In-Reply-To: <529998.patch.3ab2bae30630@nixpkgs.nixlore.dev>
References: <529998@nixpkgs.nixlore.dev> <529998.patch.3ab2bae30630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529998#discussion_r3410367676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ariang/package.nix b/pkgs/by-name/ar/ariang/package.nix
> @@ -19,7 +20,20 @@ buildNpmPackage rec {
> [...]
>    };
>  
> -  npmDepsHash = "sha256-kxoSEdM8H7M9s6U2dtCdfuvqVROEk35jAkO7MgyVVRg=";
> +  patches = [
> +    # https://github.com/mayswind/AriaNg/pull/826
> +    (fetchpatch {
> +      name = "fix-package-lock.patch";
> +      url = "https://github.com/mayswind/AriaNg/commit/7d0538b3e139bc6c56f8bc76d5f0d3d0485cbd01.patch";

Since this commit is not merged and in the repo, we must vendor the patch.
