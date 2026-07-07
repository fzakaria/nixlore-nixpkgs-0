From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tack: init at 1.0.0; init module
Date: Tue, 07 Jul 2026 23:39:24 +0000
Message-ID: <533815.rc3540306205@nixpkgs.nixlore.dev>
In-Reply-To: <533815.rc3537103174@nixpkgs.nixlore.dev>
References: <533815@nixpkgs.nixlore.dev> <533815.rc3537103174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533815#discussion_r3540306205
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nix-update-script,
> +}:
> +let
> +  # wild is only used on Linux tier-1 arches.
> +  hasWild =
> +    stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64);
> +  stdenv' = if hasWild then useWildLinker stdenv else stdenv;
> +  buildRustPackage = rustPlatform.buildRustPackage.override { stdenv = stdenv'; };

is this official policy ? is it documented anywhere other than an obscure reversion from a year ago ? if so, why didn't the previous (quite experienced) reviewer who remarked on the linker setup raise it ?
