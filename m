From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: build with openssl
Date: Wed, 09 Dec 2026 08:44:30 +0000
Message-ID: <599589.rc4853783558@nixpkgs.nixlore.dev>
In-Reply-To: <599589.rc4853738084@nixpkgs.nixlore.dev>
References: <599589@nixpkgs.nixlore.dev> <599589.rc4853738084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599589#discussion_r4853783558
X-GitHub-Login: GrimmTheShrimp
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

I make a habit of explcitly writing down these things for a few reasons:
- it'll loudly complain and fail the build if depending on openssl goes wrong, not silently fall back to something
- it'll loudly complain when upstream changes something about the support state of openssl
- it documents the fact using openssl here is a deliberate choice we make

Yes, it is slightly more code, but code is part of the documentation imo, i like to be explicit. Especially with stuff that'd be bad if it went wrong.
