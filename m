From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: 8.9.0 -> 9.3.0
Date: Fri, 08 May 2026 14:22:04 +0000
Message-ID: <509428.rc3209287486@nixpkgs.nixlore.dev>
In-Reply-To: <509428.patch.acf258e41abb@nixpkgs.nixlore.dev>
References: <509428@nixpkgs.nixlore.dev> <509428.patch.acf258e41abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509428#discussion_r3209287486
X-GitHub-Login: pbsds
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

is it possible to add this derivation to `disallowedReferences`? perhaps with `removeReferencesTo`?
