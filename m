From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] corefonts: refactor
Date: Mon, 29 Jun 2026 23:22:58 +0000
Message-ID: <534354.rc3495248729@nixpkgs.nixlore.dev>
In-Reply-To: <534354.rc3494910086@nixpkgs.nixlore.dev>
References: <534354@nixpkgs.nixlore.dev> <534354.rc3494910086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534354#discussion_r3495248729
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corefonts/package.nix b/pkgs/by-name/co/corefonts/package.nix
> @@ -127,11 +129,9 @@ stdenv.mkDerivation {
>      mv verdanaz.ttf  Verdana_Bold_Italic.ttf
>      mv webdings.ttf  Webdings.ttf.tmp
>      mv Webdings.ttf.tmp  Webdings.ttf
> +  '';
>  
> -    # using buildCommand means no phases are run
> -    # so we run the function ourselves
> -    installFonts

yes, that's the point of moving away from buildCommand. The hook is in nativeBuildInputs, but buildCommand previously stopped actual installPhase from happening, so we had to manually invoke the function the hook provides.
