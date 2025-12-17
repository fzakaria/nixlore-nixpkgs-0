From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2proxy: Move the library files to the lib output
Date: Wed, 17 Dec 2025 15:57:50 +0000
Message-ID: <471358.rc2627627680@nixpkgs.nixlore.dev>
In-Reply-To: <471358.patch.0363e8627973@nixpkgs.nixlore.dev>
References: <471358@nixpkgs.nixlore.dev> <471358.patch.0363e8627973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471358#discussion_r2627627680
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
> @@ -18,6 +20,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/libtun2proxy.a $lib/lib/libtun2proxy.a
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/libtun2proxy.so $lib/lib/libtun2proxy.so
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/libtun2proxy.so $lib/lib/libtun2proxy.dylib

```suggestion
    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/libtun2proxy${stdenv.hostPlatform.extensions.library} -t $lib/lib
```
