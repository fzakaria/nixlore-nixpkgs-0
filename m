From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Wed, 08 Oct 2025 15:34:33 +0000
Message-ID: <449436.rc2414280002@nixpkgs.nixlore.dev>
In-Reply-To: <449436.rc2414159810@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev> <449436.rc2414159810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#discussion_r2414280002
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -40,26 +42,35 @@ buildPythonPackage rec {
> [...]
> +    runHook postCheck
> +  '';
> +
>    passthru = {
>      inherit mpi;
> +
> +    tests = {
> +      mpich = mpi4py.override { mpi = mpich; };

> But we might want to think about a more generic solution.

For now, the simpliest way is to add variant e.g. python3Packages.mpi4py-mpich in python-packages.nix, then mpi4py-mpich become a blocker for upstream changes.
A more apporpriate approach would be adding passthru.variants.* into the hydra build job (also into the nixpkgs-review blocker list). That might involve nixpkgs infrastructure change.
