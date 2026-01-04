From: "poyo86" <poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxengine-evo: 2.6.4 -> 2.6.5-1
Date: Sun, 04 Jan 2026 23:32:43 +0000
Message-ID: <474169.rc2660007611@nixpkgs.nixlore.dev>
In-Reply-To: <474169.patch.81122e9ce285@nixpkgs.nixlore.dev>
References: <474169@nixpkgs.nixlore.dev> <474169.patch.81122e9ce285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474169#discussion_r2660007611
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxengine-evo/package.nix b/pkgs/by-name/nx/nxengine-evo/package.nix
> @@ -64,9 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> -    cd ..
>      mkdir -p $out/bin/ $out/share/nxengine/
> -    install bin/* $out/bin/
> +    install nxengine-evo $out/bin/

The bin directory contains the game executable, and a tool to extract assets that is only useful during compile time. So I left it out to avoid user confusion and only shipped the main game.
