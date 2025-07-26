From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: add support for darwin
Date: Sat, 26 Jul 2025 19:08:24 +0000
Message-ID: <428665.rc2233187929@nixpkgs.nixlore.dev>
In-Reply-To: <428665.patch.e9e5d9c6c5f7@nixpkgs.nixlore.dev>
References: <428665@nixpkgs.nixlore.dev> <428665.patch.e9e5d9c6c5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428665#discussion_r2233187929
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -109,7 +118,7 @@ stdenv.mkDerivation {
>      '';
>      homepage = "https://github.com/nesbox/TIC-80";
>      license = licenses.mit;
> -    platforms = platforms.linux;
> +    platforms = with platforms; linux ++ darwin;

I started to make this `inherit (SDL2.meta) platforms;`, but changed it since I don't actually have a way to test it on any other platforms right now, and they might have their own `installPhase` weirdness to deal with.
