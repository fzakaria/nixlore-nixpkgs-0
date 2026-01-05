From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] auto-multiple-choice: fix dependencies and $TEXINPUTS
Date: Mon, 05 Jan 2026 12:42:07 +0000
Message-ID: <476948.rc2661370003@nixpkgs.nixlore.dev>
In-Reply-To: <476948.patch.c0e8507e79b9@nixpkgs.nixlore.dev>
References: <476948@nixpkgs.nixlore.dev> <476948.patch.c0e8507e79b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476948#discussion_r2661370003
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
> @@ -122,23 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    LocaleGettext
> -    PerlMagick
> -    TextCSV
> -    XMLParser
> -    XMLSimple
> -    XMLWriter
> -  ]);
> +  ++ ([ perlPackages.perl ] ++ perlDeps);

Perl is linked as a library here, right? That's why we have to add perlPackages separately?
