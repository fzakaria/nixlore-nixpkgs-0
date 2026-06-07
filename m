From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.brunt: migrate to pyproject
Date: Sun, 07 Jun 2026 02:41:01 +0000
Message-ID: <528841.rc3368636608@nixpkgs.nixlore.dev>
In-Reply-To: <528841.rc3368618571@nixpkgs.nixlore.dev>
References: <528841@nixpkgs.nixlore.dev> <528841.rc3368618571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528841#discussion_r3368636608
X-GitHub-Login: MiniHarinn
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

it is somewhat needed otherwise this will results in `brunt-0.0.0` unless we also inject our `finalAttrs.version` as `setup()`'s kwarg or something similar. Do you want me to do that as a follow-up PR?
