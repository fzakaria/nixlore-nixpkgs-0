From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextpnr: Update to 0.11.1 and add support for nexus and gatemate
Date: Tue, 01 Sep 2026 23:48:06 +0000
Message-ID: <557828.rc3909469455@nixpkgs.nixlore.dev>
In-Reply-To: <557828.patch.5414d6db3541@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev> <557828.patch.5414d6db3541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828#discussion_r3909469455
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -28,33 +48,78 @@ let
> [...]
> +  checkValidGuiLibs =
> +    if enableGui && (qtbase == null || wrapQtAppsHook == null || qtwayland == null) then
> +      lib.throw ''
> +        No qtbase, wrapQtAppsHook, qtwayland provided. Please call this package using
> +        pkgs.libsForQt5.callPackage or equivalent.
> +      ''
> +    else
> +      "";

This is not needed.
