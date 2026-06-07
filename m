From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.brunt: migrate to pyproject
Date: Sun, 07 Jun 2026 02:22:47 +0000
Message-ID: <528841.rc3368618571@nixpkgs.nixlore.dev>
In-Reply-To: <528841.patch.98b2e390fc8b@nixpkgs.nixlore.dev>
References: <528841@nixpkgs.nixlore.dev> <528841.patch.98b2e390fc8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528841#discussion_r3368618571
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brunt/default.nix b/pkgs/development/python-modules/brunt/default.nix
> @@ -12,14 +14,21 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    sha256 = "e704627dc7b9c0a50c67ae90f1d320b14f99f2b2fc9bf1ef0461b141dcf1bce9";
> +    hash = "sha256-5wRifce5wKUMZ66Q8dMgsU+Z8rL8m/HvBGGxQdzxvOk=";
>    };
>  
> -  propagatedBuildInputs = [
> +  build-system = [
> +    setuptools
> +    setuptools-scm

Please patch out setuptools-scm because the fact that we previously built it without shows that it isn't needed.
