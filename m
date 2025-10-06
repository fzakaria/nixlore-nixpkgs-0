From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerberus: Fix runtime path look-up
Date: Mon, 06 Oct 2025 16:44:10 +0000
Message-ID: <445142.rc2407397611@nixpkgs.nixlore.dev>
In-Reply-To: <445142.patch.2b489fb4fbd1@nixpkgs.nixlore.dev>
References: <445142@nixpkgs.nixlore.dev> <445142.patch.2b489fb4fbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445142#discussion_r2407397611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cerberus/package.nix b/pkgs/by-name/ce/cerberus/package.nix
> @@ -17,15 +21,32 @@ ocamlPackages.buildDunePackage {
>      hash = "sha256-++fCZvk4ee166eciipTQ8GId6DWrG6aonAzHpK/10f0=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-runtime-lookup";
> +      url = "https://patch-diff.githubusercontent.com/raw/rems-project/cerberus/pull/980.patch";

Since the PR is not merged yet, we must fetch every commit individually to not break the FOD on changes.
