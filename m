From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build by relaxing wand dependency
Date: Wed, 25 Mar 2026 05:27:32 +0000
Message-ID: <503253.rc2985856321@nixpkgs.nixlore.dev>
In-Reply-To: <503253.rc2985773764@nixpkgs.nixlore.dev>
References: <503253@nixpkgs.nixlore.dev> <503253.rc2985773764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503253#discussion_r2985856321
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
> @@ -4,9 +4,27 @@
> [...]
>    nixosTests,
> -  python3Packages,
> +  python3,
>  }:
> -python3Packages.buildPythonApplication rec {
> +let
> +  py = python3 // {
> +    pkgs = python3.pkgs.overrideScope (

I assume that they set an upper limit because of potential compatibility issues, and introducing breaking API changes seems like it could cause issues especially in a dynamically typed language.
