From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlMinimal: disable ca-fallback for gnutls
Date: Sat, 20 Sep 2025 13:41:38 +0000
Message-ID: <444638.rc2365634681@nixpkgs.nixlore.dev>
In-Reply-To: <444638.patch.1253c15ea8dc@nixpkgs.nixlore.dev>
References: <444638@nixpkgs.nixlore.dev> <444638.patch.1253c15ea8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444638#discussion_r2365634681
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -179,8 +179,8 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.enableFeature ldapSupport "ldap")
>      (lib.enableFeature ldapSupport "ldaps")
>      (lib.enableFeature websocketSupport "websockets")
> -    # --with-ca-fallback is only supported for openssl and gnutls https://github.com/curl/curl/blame/curl-8_0_1/acinclude.m4#L1640
> -    (lib.withFeature (opensslSupport || gnutlsSupport) "ca-fallback")
> +    # --with-ca-fallback is only supported for openssl https://github.com/curl/curl/blame/curl-8_16_0/acinclude.m4#L1258
> +    (lib.withFeature (opensslSupport) "ca-fallback")

```suggestion
    (lib.withFeature opensslSupport "ca-fallback")
```
