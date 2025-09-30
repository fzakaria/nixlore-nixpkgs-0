From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 06:48:01 +0000
Message-ID: <447375.rc2390041338@nixpkgs.nixlore.dev>
In-Reply-To: <447375.patch.b4999b227442@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev> <447375.patch.b4999b227442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#discussion_r2390041338
X-GitHub-Login: GrimmTheShrimp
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

*WHAT???* Why can't this just be `buildPythonPackage` ? `toPythonModule` on a stdenv drv makes little sense if the python thing is always there and always being used.

You have a commit for this change, but no arguments as to *why* this would be needed. I won't accept this, at the very least not without very good reasoning.
