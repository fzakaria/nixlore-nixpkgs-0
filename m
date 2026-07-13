From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Mon, 13 Jul 2026 12:11:41 +0000
Message-ID: <539100.rc3570510635@nixpkgs.nixlore.dev>
In-Reply-To: <539100.rc3567144191@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev> <539100.rc3567144191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#discussion_r3570510635
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -36,14 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        # https://github.com/apple/swift-crypto/commit/35703579f63c2518fc929a1ce49805ba6134137c
> +        # Keep the direct swift-crypto dependency local instead of letting SwiftPM fetch it.
>          tag = "3.7.1";
>          hash = "sha256-zxmHxTryAezgqU5qjXlFFThJlfUsPxb1KRBan4DSm9A=";
>        };
>      in
>      ''
> +      make patch-package-swift-legacy

Fixed in ec3dfbf2dea1. Added Swift 6+ guard above this line
