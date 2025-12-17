From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2proxy: Move the library files to the lib output
Date: Wed, 17 Dec 2025 07:38:21 +0000
Message-ID: <471358.rc2625932932@nixpkgs.nixlore.dev>
In-Reply-To: <471358.patch.0363e8627973@nixpkgs.nixlore.dev>
References: <471358@nixpkgs.nixlore.dev> <471358.patch.0363e8627973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471358#discussion_r2625932932
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
> @@ -18,6 +20,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/tun2proxy-bin $out/bin/tun2proxy-bin
> +    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/udpgw-server $out/bin/udpgw-server
> +
> +    install -D target/tun2proxy.h $lib/include/tun2proxy.h

i guess just `lib` for libraries and `dev` for headers... We assume this for all packages
