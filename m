From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2025.10 -> 2026.03
Date: Mon, 15 Jun 2026 21:49:44 +0000
Message-ID: <532010.rc3416777425@nixpkgs.nixlore.dev>
In-Reply-To: <532010.patch.2b5d08293b1f@nixpkgs.nixlore.dev>
References: <532010@nixpkgs.nixlore.dev> <532010.patch.2b5d08293b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532010#discussion_r3416777425
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koreader/package.nix b/pkgs/by-name/ko/koreader/package.nix
> @@ -92,6 +92,7 @@ stdenv.mkDerivation {
>    + ''
>      ln -sf ${openssl.out}/lib/libcrypto.so.3 $out/lib/koreader/libs/libcrypto.so.1.1
>      ln -sf ${openssl.out}/lib/libssl.so.3 $out/lib/koreader/libs/libssl.so.1.1
> +    ln -sf ${sdl3}/lib/libSDL3.so.0 $out/lib/koreader/libs/libSDL3.so.0

```suggestion
   ln -sf ${lib.getLib openssl}/lib/libcrypto.so.3 $out/lib/koreader/libs/libcrypto.so.1.1
   ln -sf ${lib.getLib openssl}/lib/libssl.so.3 $out/lib/koreader/libs/libssl.so.1.1
    ln -sf ${lib.getLib sdl3}/lib/libSDL3.so.0 $out/lib/koreader/libs/libSDL3.so.0
```
Can we try this?
