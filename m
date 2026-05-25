From: "fauxmight" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: 8.9.0 -> 9.3.0
Date: Mon, 25 May 2026 02:46:34 +0000
Message-ID: <509428.rc3295832064@nixpkgs.nixlore.dev>
In-Reply-To: <509428.rc3209287486@nixpkgs.nixlore.dev>
References: <509428@nixpkgs.nixlore.dev> <509428.rc3209287486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509428#discussion_r3295832064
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

Yes, unfortunately, the new 9.3 updated binary requires both at runtime.

In Ubuntu (the intended distribution for the prepackaged .deb) this is not as complicated an issue: Debian/Ubuntu continue to independently maintain their own weird libcurl with the CURL_GNUTLS_3 symbol, but in NixOS, this becomes a non-trivial matter.

If this is a hard deal-breaker in `nixpkgs`, I do understand and will simply remove the package.

If you see a different way around the matter, I am willing to learn.
