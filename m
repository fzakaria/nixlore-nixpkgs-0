From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contour: fix build on darwin
Date: Thu, 27 Nov 2025 09:42:27 +0000
Message-ID: <465417.rc2567814385@nixpkgs.nixlore.dev>
In-Reply-To: <465417.patch.92b163cbc9cc@nixpkgs.nixlore.dev>
References: <465417@nixpkgs.nixlore.dev> <465417.patch.92b163cbc9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465417#discussion_r2567814385
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
> @@ -85,14 +88,14 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir $out/Applications
>      cp -r $out/contour.app/Contents/Resources/terminfo $terminfo/share
>      mv $out/contour.app $out/Applications
> -    ln -s $out/bin $out/Applications/contour.app/Contents/MacOS
> +    ln -s $out/Applications/contour.app/Contents/MacOS $out/bin

I guess `$out/bin` being a symlink may create some weird issues when users are installing with e.g. home-manager, but I'm not sure. Please don't try this.
