From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2proxy: Move the library files to the lib output
Date: Tue, 16 Dec 2025 17:25:18 +0000
Message-ID: <471358.rc2624135086@nixpkgs.nixlore.dev>
In-Reply-To: <471358.patch.0363e8627973@nixpkgs.nixlore.dev>
References: <471358@nixpkgs.nixlore.dev> <471358.patch.0363e8627973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471358#discussion_r2624135086
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
> @@ -18,6 +20,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    runHook preInstall
> +
> +    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/tun2proxy-bin $out/bin/tun2proxy-bin
> +    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/udpgw-server $out/bin/updgw-server
> +
> +    install -D target/tun2proxy.h $lib/include/tun2proxy.h
> +    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/libtun2proxy.so $lib/lib/libtun2proxy.so
> +    install -D target/${stdenv.hostPlatform.rust.rustcTarget}/release/libtun2proxy.a $lib/lib/libtun2proxy.a

So this shouldn't interfere with cc wrapper anymore, right?


It put the library files in the lib output and the header is in out:
```
[nix-shell:~/projects/nixpkgs]$ tree result result-lib/
result
├── bin
│   ├── tun2proxy-bin
│   └── updgw-server
├── include
│   └── tun2proxy.h
└── nix-support
    └── propagated-build-inputs
result-lib/
└── lib
    ├── libtun2proxy.a
    └── libtun2proxy.so

6 directories, 6 files
```
