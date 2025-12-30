From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neverball: add support for darwin
Date: Tue, 30 Dec 2025 20:34:54 +0000
Message-ID: <475399.rc2653859790@nixpkgs.nixlore.dev>
In-Reply-To: <475399.patch.2ce53c31d230@nixpkgs.nixlore.dev>
References: <475399@nixpkgs.nixlore.dev> <475399.patch.2ce53c31d230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475399#discussion_r2653859790
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
> @@ -31,24 +33,44 @@ stdenv.mkDerivation rec {
> [...]
>      SDL2_ttf
>      libvorbis
> -    libX11
>      gettext
>      physfs
> +  ]
> +  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
> +    libX11

Moving `libX11` down here causes an unnecessary rebuild on Linux, which I was initially trying to avoid. But the changes to `installPhase` below are causing that anyway, because the new version has an extra newline unless I structure the braces and quotes weirdly.
