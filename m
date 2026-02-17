From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Tue, 17 Feb 2026 19:33:18 +0000
Message-ID: <491472.rc2818724186@nixpkgs.nixlore.dev>
In-Reply-To: <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev> <491472.patch.de5dec98665a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#discussion_r2818724186
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
> @@ -18,17 +22,18 @@ let
> [...]
> +buildPythonPackage (finalAttrs: {
>    pname = "argostranslate";
>    version = "1.9.6";
> -
> -  format = "setuptools";
> +  pyproject = true;
>  
>    src = fetchPypi {

This has a github repo at https://github.com/argosopentech/argos-translate. Would you be willing to use `fetchFromGitHub`? We prefer it for supply chain security (namely, all changes made there are visible). 

Releases are tagged as "v${finalAttrs.version}" as in "v1.11.0": https://github.com/argosopentech/argos-translate/releases/tag/v1.11.0
