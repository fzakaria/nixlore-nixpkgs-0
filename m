From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contour: fix build on darwin
Date: Sat, 29 Nov 2025 05:34:51 +0000
Message-ID: <465417.rc2572815681@nixpkgs.nixlore.dev>
In-Reply-To: <465417.rc2567814385@nixpkgs.nixlore.dev>
References: <465417@nixpkgs.nixlore.dev> <465417.rc2567814385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465417#discussion_r2572815681
X-GitHub-Login: moni-dz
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

opted to symlink the binary instead
