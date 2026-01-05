From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sipsimple: fix build with gcc15; refactor and modernize
Date: Mon, 05 Jan 2026 14:31:39 +0000
Message-ID: <477157.rc2661706878@nixpkgs.nixlore.dev>
In-Reply-To: <477157.patch.1b6bf4b9aacc@nixpkgs.nixlore.dev>
References: <477157@nixpkgs.nixlore.dev> <477157.patch.1b6bf4b9aacc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477157#discussion_r2661706878
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
> @@ -63,15 +30,15 @@ let
>        '') extDep.patches
>      );
>  in
> -buildPythonPackage rec {
> -  pname = "python3-sipsimple";
> +buildPythonPackage (finalAttrs: {
> +  pname = "sipsimple";

Meh…

https://github.com/AGProjects/python3-sipsimple/blob/2511d6b6536f5ccb22916a9ee552ff6ab33b904d/sipsimple/__info__.py#L4

The upstream project's name is specifically `python3-sipsimple`, not just `sipsimple`. And we have other `python3*Packages` entries that start with `python3-`, and tons with `python-`. So if anything, the package's attribute should prolly be renamed to `python3-sipsimple`.
