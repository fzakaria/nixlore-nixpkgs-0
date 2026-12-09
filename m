From: "kafu-densha" <kafu-densha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: build with openssl
Date: Wed, 09 Dec 2026 08:40:27 +0000
Message-ID: <599589.rc4853738084@nixpkgs.nixlore.dev>
In-Reply-To: <599589.patch.2a2e338fb402@nixpkgs.nixlore.dev>
References: <599589@nixpkgs.nixlore.dev> <599589.patch.2a2e338fb402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599589#discussion_r4853738084
X-GitHub-Login: kafu-densha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
> @@ -100,14 +100,17 @@ stdenv.mkDerivation (finalAttrs: {
>      "--with-dbusdir=${placeholder "out"}/share/dbus-1"
>    ]
>    ++ lib.optional (libusb1 != null) "--enable-libusb"
> -  ++ lib.optional (gnutls != null) "--enable-ssl"
> +  ++ lib.optionals (openssl != null) [
> +    "--enable-ssl"
> +    "--with-tls=openssl"

do we need to specify this directly? it seems that it looks for openssl itself, unless that doesn’t work?
https://github.com/OpenPrinting/cups/blob/ef80eeaea51430a055948240eea3f28ef5354edf/config-scripts/cups-tls.m4#L24
