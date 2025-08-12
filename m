From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 15:34:35 +0000
Message-ID: <431756.rc2270301743@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270301743
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -173,6 +173,83 @@ let
> [...]
> +  inherit (stdenv)
> +    hostPlatform
> +    buildPlatform
> +    targetPlatform
> +    extraNativeBuildInputs
> +    extraBuildInputs
> +    extraSandboxProfile
> +    __extraImpureHostDeps

`__extraImpureHostDeps` dates to https://github.com/NixOS/nixpkgs/commit/fa9c81f694680. In the Darwin stdenv, it's set to `commonImpureHostDeps`: https://github.com/NixOS/nixpkgs/commit/49a5791bc4f20. The Darwin stdenv appears to be the only user.
