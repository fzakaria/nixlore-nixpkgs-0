From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ufo-extractor: init at 0.8.1
Date: Sun, 01 Feb 2026 13:44:44 +0000
Message-ID: <482691.rc2751257261@nixpkgs.nixlore.dev>
In-Reply-To: <482691.rc2738031648@nixpkgs.nixlore.dev>
References: <482691@nixpkgs.nixlore.dev> <482691.rc2738031648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482691#discussion_r2751257261
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufo-extractor/default.nix b/pkgs/development/python-modules/ufo-extractor/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchPypi,
> +}:
> +buildPythonPackage rec {
> +  pname = "ufo-extractor";
> +  version = "0.8.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Generally, it is better to fetch from the original source and make nix (package manager) not rely on another third party package manager. It is sometime necessary to fetchPypi but I don't think this is the case here. So generally speaking for python: fetchFromGitHub > fetchPypi (sdist) > fetchPypi (wheels)
