From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Wed, 20 May 2026 17:14:29 +0000
Message-ID: <521960.rc3275787566@nixpkgs.nixlore.dev>
In-Reply-To: <521960.patch.73164ed021c5@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev> <521960.patch.73164ed021c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#discussion_r3275787566
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
> @@ -54,25 +57,61 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Use 10.13 to match our SDK-minimum and avoid the sdl2-compat version check.
> +    export MACOSX_DEPLOYMENT_TARGET=10.13
> +  '';
> +
> +  preBuild = ''
> +    export NIX_LDFLAGS="$NIX_LDFLAGS ${
> +      lib.concatMapStringsSep " " (x: "-rpath ${lib.getLib x}/lib") sharedLibs
> +    }"

Can this be set in `env.NIX_LDFLAGS`?

Darwin uses absolute install names for dylibs. Just linking the libraries should refer to them by their absolute path in the store. If that’s not sufficient (e.g., the application `dlopen`s its dependencies), can that be documented here?
