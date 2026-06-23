From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: 3.24.6 -> 3.25.2; bulk upgrade of petsc related packages
Date: Tue, 23 Jun 2026 01:46:15 +0000
Message-ID: <519873.rc3456491309@nixpkgs.nixlore.dev>
In-Reply-To: <519873.rc3455380600@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev> <519873.rc3455380600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873#discussion_r3456491309
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firedrake-ufl/default.nix b/pkgs/development/python-modules/firedrake-ufl/default.nix
> @@ -0,0 +1,12 @@
> +{
> +  fenics-ufl,
> +}:
> +
> +fenics-ufl.overrideAttrs (oldAttrs: rec {

both firedrake and fenics pin a specific version but not the same
as numeric software, the dev don't guarantee the consistency when we relax dependency.

https://github.com/firedrakeproject/firedrake/blob/2026.4.1/pyproject.toml#L20-L22
https://github.com/FEniCS/dolfinx/blob/v0.11.0.post0/python/pyproject.toml#L29
