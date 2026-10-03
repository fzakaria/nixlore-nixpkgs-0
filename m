From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.snakemake: update dependencies to what upstream uses
Date: Sat, 03 Oct 2026 17:33:55 +0000
Message-ID: <557487.rc4174144884@nixpkgs.nixlore.dev>
In-Reply-To: <557487.patch.61fb61cd303c@nixpkgs.nixlore.dev>
References: <557487@nixpkgs.nixlore.dev> <557487.patch.61fb61cd303c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557487#discussion_r4174144884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xrootd/default.nix b/pkgs/development/python-modules/xrootd/default.nix
> @@ -14,6 +14,16 @@ buildPythonPackage rec {
> 
>    sourceRoot = "${src.name}/python";
> 
> +  # The VERSION file exported from the upstream git repository contains an
> +  # unexpanded `$Format:%(describe)$` placeholder, and there is no git
> +  # repository available to `git describe`, so upstream's `get_version()`
> +  # would fall back to a `5.9-rc<date>` development version and fail the
> +  # pythonMetadataCheckPhase. Write the actual version instead.

This is because we fetch from the tarball and ignore gitattributes because it is not reproducible.
