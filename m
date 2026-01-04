From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyguard: 1.15.2 -> 2.1.0
Date: Sun, 04 Jan 2026 19:38:23 +0000
Message-ID: <474927.rc2659881352@nixpkgs.nixlore.dev>
In-Reply-To: <474927.patch.34ac3e038438@nixpkgs.nixlore.dev>
References: <474927@nixpkgs.nixlore.dev> <474927.patch.34ac3e038438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474927#discussion_r2659881352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
> @@ -78,16 +81,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    installPhase = ''
>      runHook preInstall
>  
> -    cp -r desktopApp/build/compose/binaries/main/app/Keyguard $out
> -    install -Dm0644 $out/lib/Keyguard.png $out/share/pixmaps/keyguard.png
> +    cp --recursive desktopApp/build/compose/binaries/main-release/app/Keyguard $out
> +    install -D --mode=0644 $out/lib/Keyguard.png $out/share/icons/hicolor/512x512/apps/keyguard.png

Expanding those well known arguments is not always a good idea and actually might decrease readability.
