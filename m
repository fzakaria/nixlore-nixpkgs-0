From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-monochrome-emoji: use installFonts, rootDir
Date: Tue, 19 May 2026 03:42:17 +0000
Message-ID: <513776.rc3263509018@nixpkgs.nixlore.dev>
In-Reply-To: <513776.rc3144075039@nixpkgs.nixlore.dev>
References: <513776@nixpkgs.nixlore.dev> <513776.rc3144075039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513776#discussion_r3263509018
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix b/pkgs/by-name/no/noto-fonts-monochrome-emoji/package.nix
> @@ -17,13 +18,12 @@ stdenvNoCC.mkDerivation {
> [...]
>  
> -    install -m444 -Dt $out/share/fonts/noto ofl/notoemoji/*.ttf
> -    ${rename}/bin/rename 's/\[.*\]//' $out/share/fonts/noto/*
> +  nativeBuildInputs = [ installFonts ];
>  
> -    runHook postInstall
> +  postFixup = ''
> +    ${rename}/bin/rename 's/\[.*\]//' $out/share/fonts/truetype/*

Dropped this rename entirely in 3dbe27922b7b5413e355c1351a681784ee57f313 per pancaek's suggestion.
