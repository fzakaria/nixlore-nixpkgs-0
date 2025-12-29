From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.funsor: fix build with recent torch
Date: Mon, 29 Dec 2025 22:28:42 +0000
Message-ID: <475165.rc2651877404@nixpkgs.nixlore.dev>
In-Reply-To: <475165.rc2651872805@nixpkgs.nixlore.dev>
References: <475165@nixpkgs.nixlore.dev> <475165.rc2651872805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475165#discussion_r2651877404
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
> @@ -43,6 +44,14 @@ buildPythonPackage rec {
>      hash = "sha256-Prj1saT0yoPAP8rDE0ipBEpR3QMk4PS12VSJlxc22p8=";
>    };
>  
> +  patches = [
> +    # Compatibility with torch >= 2.5 (arg_constraints is now a property)
> +    (fetchpatch {
> +      url = "https://github.com/pyro-ppl/funsor/pull/610.patch";

It's fine to pick from an unmerged PR, but you should avoid the PR (non-static) link at all cost.
Use `https://github.com/pyro-ppl/funsor/pull/610/changes/c5e2a48d73cad4e98058147af4090171272a44e5.patch` instead.
