From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 16:41:42 +0000
Message-ID: <437567.rc2304631016@nixpkgs.nixlore.dev>
In-Reply-To: <437567.rc2304616650@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev> <437567.rc2304616650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#discussion_r2304631016
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
> @@ -48,6 +42,22 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru = lib.optionalAttrs buildPackages.pandoc.compiler.bootstrapAvailable {
> +    man = stdenv.mkDerivation {
> +      pname = "${pname}-man";
> +      inherit version src meta;
> +      sourceRoot = "${src.name}/docs";
> +      nativeBuildInputs = [
> +        cmake
> +        buildPackages.pandoc

I didn't test, I essentially just copied what was there before.
