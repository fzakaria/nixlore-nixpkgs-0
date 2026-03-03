From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 21:03:26 +0000
Message-ID: <495715.rc2880468672@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877983209@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877983209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2880468672
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
> @@ -49,21 +50,7 @@ let
> [...]
> -          dst_truetype=$out/share/fonts/truetype/NerdFonts/${dirName}
> -
> -          find -name \*.otf -exec mkdir -p $dst_opentype \; -exec cp -p {} $dst_opentype \;
> -          find -name \*.ttf -exec mkdir -p $dst_truetype \; -exec cp -p {} $dst_truetype \;
> -
> -          runHook postInstall
> -        '';
> +      nativeBuildInputs = [ installFonts ];

> > Are you sure this is equivalent? In terms of the tree of $out...
> 
> All the same files, but with different directory structure due the implementation of `installFonts`.

OK.
