From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 15:21:50 +0000
Message-ID: <571327.rc4208655128@nixpkgs.nixlore.dev>
In-Reply-To: <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4208655128
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -393,21 +367,20 @@ stdenv.mkDerivation (finalAttrs: {
>    dontWrapQtApps = true;
>  
>    postInstall =
> -    ""
>      # Gcc references
> -    + lib.optionalString (hasFeature "gnuradio-runtime") ''
> -      remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
> +    lib.optionalString (hasFeature "gnuradio-runtime") ''

This `""` is meant for making the formatting consistent in case we'll want to add more of these `optionalString`s upfront. However I won't mind too much this change.
