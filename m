From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Wed, 06 May 2026 20:58:17 +0000
Message-ID: <514876.rc3197455306@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.1dba638e858f@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.1dba638e858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3197455306
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +
> +  gmp,
> +}:
> +let
> +  version = "0.9.7";

Don't use `let ... in` for versions, since this isn't friendly for overrides. Use `stdenv.mkDerivation (finalAttrs: { ... })` instead.
