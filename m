From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: add matscipy (build failing)
Date: Tue, 12 Aug 2025 20:28:07 +0000
Message-ID: <433184.rc2271140715@nixpkgs.nixlore.dev>
In-Reply-To: <433184.patch.0413834243a2@nixpkgs.nixlore.dev>
References: <433184@nixpkgs.nixlore.dev> <433184.patch.0413834243a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433184#discussion_r2271140715
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matscipy/default.nix b/pkgs/development/python-modules/matscipy/default.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildPythonPackage,
> +  pythonOlder,
> +  setuptools,

in `pkgs/development/python-modules` you need to import each dependency at a package:
```suggestion
  setuptools,
  meson,
  meson-python,
  ninja,
  cython,
  numpy,
  scipy,
  ase,
  packaging,
```
