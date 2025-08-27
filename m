From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 16:37:34 +0000
Message-ID: <437567.rc2304616713@nixpkgs.nixlore.dev>
In-Reply-To: <437567.patch.ad1e76f3ab36@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev> <437567.patch.ad1e76f3ab36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#discussion_r2304616713
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
> @@ -48,6 +42,22 @@ stdenv.mkDerivation rec {
> [...]
> +      sourceRoot = "${src.name}/docs";
> +      nativeBuildInputs = [
> +        cmake
> +        buildPackages.pandoc
> +      ];
> +      cmakeFlags = [
> +        "-DBUILD_MAN=YES"
> +        "-DBUILD_TOOLS=YES"

This still has to be enabled?
