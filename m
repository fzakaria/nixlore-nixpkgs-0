From: "fauxmight" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: 8.9.0 -> 9.3.0
Date: Sat, 23 May 2026 15:55:22 +0000
Message-ID: <509428.rc3293069010@nixpkgs.nixlore.dev>
In-Reply-To: <509428.rc3209287486@nixpkgs.nixlore.dev>
References: <509428@nixpkgs.nixlore.dev> <509428.rc3209287486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509428#discussion_r3293069010
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
> @@ -38,17 +43,60 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      stdenv.cc.cc.lib
>      alsa-lib
> +    curl # libsentry.so requires SONAME libcurl.so.4 with the "CURL_OPENSSL_4" symbol
> +
> +    # ... but libwbhttpsclient.so requires SONAME libcurl-gnutls.so.4 with the "CURL_GNUTLS_3" symbol
> +    (curlWithGnuTls.overrideAttrs (previousAttrs: rec {

I am not understanding what we are looking to accomplish by doing so.

The application ends up requiring BOTH:
`libcurl.so.4` with `CURL_OPENSSL_4`
*and*
`libcurl-gnutls.so.4` with `CURL_GNUTLS_3`.

It appears that `disallowedReferences` and `removeReferencesTo` would be used to cause the derivation to fail if one or the other is present; we need both.

EDIT: If I misunderstood the intent of your advice, please enlighten me.
