From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.paste: 3.10.1 -> 3.11.0
Date: Tue, 24 Nov 2026 12:26:40 +0000
Message-ID: <592453.rc4679956067@nixpkgs.nixlore.dev>
In-Reply-To: <592453.patch.1bfe6c4f59d2@nixpkgs.nixlore.dev>
References: <592453@nixpkgs.nixlore.dev> <592453.patch.1bfe6c4f59d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592453#discussion_r4679956067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
> @@ -5,18 +5,12 @@
> [...]
> -  pythonPackages = python3Packages.overrideScope (
> -    final: prev: {
> -      paste = prev.paste.override { setuptools = prev.setuptools_80; };
> -    }
> -  );
> -
> -  inherit (pythonPackages.python) sitePackages;
> +  python = python3;

I would prefer keeping pythonPackages here to easily add overrideScope back or better we switch to python3 everywhere and avoid this alias altogether.
