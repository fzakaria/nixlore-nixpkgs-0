From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-fonts: use installFonts
Date: Mon, 07 Sep 2026 10:47:33 +0000
Message-ID: <560611.rc3948960598@nixpkgs.nixlore.dev>
In-Reply-To: <560611.patch.32047dffc332@nixpkgs.nixlore.dev>
References: <560611@nixpkgs.nixlore.dev> <560611.patch.32047dffc332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560611#discussion_r3948960598
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
> @@ -49,20 +50,16 @@ let
>  
>        sourceRoot = ".";
>  
> -      installPhase =
> +      nativeBuildInputs = [ installFonts ];
> +      dontInstallFonts = true;
> +
> +      postInstall =

I'd keep naming this `installPhase`.
