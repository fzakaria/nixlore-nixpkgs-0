From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 07:05:25 +0000
Message-ID: <447375.rc2390088050@nixpkgs.nixlore.dev>
In-Reply-To: <447375.rc2390041338@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev> <447375.rc2390041338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#discussion_r2390088050
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
> @@ -1,74 +1,61 @@
> [...]
> +  pythonRecompileBytecodeHook,
> +  pythonImportsCheckHook,
> +  coin3d,
>    soqt,
> +  libGLU,
>  }:
> +toPythonModule (
> +  stdenv.mkDerivation (finalAttrs: {

Upstream recommend the standard cmake build/install procedure. This is the way how archlinux package it. The setup.py script is less maintained, i have to  apply a patch to pass the build.
