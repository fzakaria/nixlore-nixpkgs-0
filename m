From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move python packages qbisi maintain to finalAttrs
Date: Mon, 05 Jan 2026 10:44:12 +0000
Message-ID: <477064.rc2661060905@nixpkgs.nixlore.dev>
In-Reply-To: <477064.patch.dd9517ef2d4b@nixpkgs.nixlore.dev>
References: <477064@nixpkgs.nixlore.dev> <477064.patch.dd9517ef2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477064#discussion_r2661060905
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petsctools/default.nix b/pkgs/development/python-modules/petsctools/default.nix
> @@ -41,13 +41,13 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      pytestCheckHook
>    ]
> -  ++ optional-dependencies.petsc4py;
> +  ++ finalAttrs.optional-dependencies.petsc4py;

```suggestion
  ++ finalAttrs.passthru.optional-dependencies.petsc4py;
```
- https://github.com/NixOS/nixpkgs/issues/477007
