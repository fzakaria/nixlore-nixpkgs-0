From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: 4.34 -> 4.38M3
Date: Sun, 16 Nov 2025 15:54:49 +0000
Message-ID: <462225.rc2532045574@nixpkgs.nixlore.dev>
In-Reply-To: <462225.rc2531982113@nixpkgs.nixlore.dev>
References: <462225@nixpkgs.nixlore.dev> <462225.rc2531982113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462225#discussion_r2532045574
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
> @@ -9,29 +9,29 @@
> [...]
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {
>    pname = "swt";
> -  version = "4.34";
> -  fullVersion = "${finalAttrs.version}-202411201800";
> -
> +  version = "4.38M3";
> +  # do not use `finalAttrs.version` below, as the URL would never exist

Oh I see you are talking about a situation where someone is overriding the package. In general, whenever someone is overriding a `version` of an attribute, they always have to also override the `src` as well, and the fact the original expression has a `rec` doesn't help them.
