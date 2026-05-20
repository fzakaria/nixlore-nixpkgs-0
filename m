From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Wed, 20 May 2026 15:03:08 +0000
Message-ID: <521960.rc3274993440@nixpkgs.nixlore.dev>
In-Reply-To: <521960.patch.73164ed021c5@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev> <521960.patch.73164ed021c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#discussion_r3274993440
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
> @@ -54,25 +57,61 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  preConfigure = lib.optionalString stdenv.isDarwin ''
> +    # Homebrew is not available in the Nix sandbox; strip it so the configure
> +    # script does not attempt to resolve dependencies via brew.
> +    export PATH="$(echo "$PATH" | tr ':' '\n' | grep -vi 'homebrew' | paste -sd:)"
> +
> +    # sdl2-compat >= 2.x requires MAC_OS_X_VERSION_MIN_REQUIRED >= 10.7.
> +    # Use 10.13 to match our SDK-minimum and avoid the sdl2-compat version check.
> +    export MACOSX_DEPLOYMENT_TARGET=10.13

Can this be set using `env.MACOSX_DEPLOYMENT_TARGET = "10.13";` instead?
