From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-manjari: use installFonts
Date: Sun, 06 Sep 2026 19:55:36 +0000
Message-ID: <560601.rc3945094784@nixpkgs.nixlore.dev>
In-Reply-To: <560601.patch.0bf733b8d35a@nixpkgs.nixlore.dev>
References: <560601@nixpkgs.nixlore.dev> <560601.patch.0bf733b8d35a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560601#discussion_r3945094784
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smc-manjari/package.nix b/pkgs/by-name/sm/smc-manjari/package.nix
> @@ -22,16 +23,14 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      gnumake
>      python3Packages.fontmake
> +    installFonts
>    ];
>  
>    buildFlags = [ "otf" ] ++ lib.optional truetype "ttf";
>  
>    installPhase = ''

Perhaps we should move those steps in a `postInstall` hook now that we use `installFonts` ?
