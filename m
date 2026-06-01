From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: add ability to use alternative gui toolkits
Date: Mon, 01 Jun 2026 11:29:41 +0000
Message-ID: <526194.rc3333753520@nixpkgs.nixlore.dev>
In-Reply-To: <526194.patch.6ea498c44836@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev> <526194.patch.6ea498c44836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194#discussion_r3333753520
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -140,6 +140,12 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
>      libpulseaudio.dev
>      qt6Packages.qtwayland
> +  ]
> +  ++ lib.optionals (withGtk && stdenv.hostPlatform.isLinux) [

I'm guessing `qt6Packages.qtwayland` isn't required for the GTK interface? The general linux array will need adjusting.
Same for `qt6Packages.qtbase` `qt6Packages.qtmultimedia`

`qt6Packages.wrapQtAppsHook` probably also could be optional
