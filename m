From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: add ability to use alternative gui toolkits
Date: Mon, 01 Jun 2026 11:48:02 +0000
Message-ID: <526194.rc3333858740@nixpkgs.nixlore.dev>
In-Reply-To: <526194.rc3333753520@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev> <526194.rc3333753520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194#discussion_r3333858740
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

I guess this question also applies to the Cocoa/AppKit default on darwin
