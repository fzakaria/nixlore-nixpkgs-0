From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Wed, 09 Dec 2026 15:34:35 +0000
Message-ID: <578423.rc4859066748@nixpkgs.nixlore.dev>
In-Reply-To: <578423.rc4858956206@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev> <578423.rc4858956206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423#discussion_r4859066748
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209153435.QBRO3phthn3KFhrMY5WnFhKCLRchqoXqvtsjYWiyaLU@z>

> diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
> @@ -13,6 +13,14 @@ let
>    pythonPackages = python3Packages.overrideScope (
>      final: prev: {
>        paste = prev.paste.override { setuptools = prev.setuptools_80; };
> +      wtforms = prev.wtforms.overridePythonAttrs (oldAttrs: {
> +        version = "3.2.1";

Why not? This would be the only package needing a separate `3_2`wtforms derivation.  When a new version of mediagoblin is released, chances are, we don't need the `wtforms_3_2` derivation at all anymore.
