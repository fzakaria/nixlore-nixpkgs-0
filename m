From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.mc: fix build
Date: Sun, 11 Oct 2026 14:14:09 +0000
Message-ID: <572567.rc4241886171@nixpkgs.nixlore.dev>
In-Reply-To: <572567.patch.0e54deaf8f2e@nixpkgs.nixlore.dev>
References: <572567@nixpkgs.nixlore.dev> <572567.patch.0e54deaf8f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572567#discussion_r4241886171
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mc/package.nix b/pkgs/by-name/mc/mc/package.nix
> @@ -83,12 +83,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  postFixup = lib.optionalString ((!stdenv.hostPlatform.isDarwin) && x11Support) ''
> -    # libX11.so is loaded dynamically so autopatch doesn't detect it
> -    patchelf \
> -      --add-needed ${libx11}/lib/libX11.so \
> -      $out/bin/mc
> -  '';
> +  postFixup =
> +    lib.optionalString ((!stdenv.hostPlatform.isDarwin) && x11Support && !stdenv.hostPlatform.isStatic)

```suggestion
    lib.optionalString (!stdenv.hostPlatform.isDarwin && x11Support && !stdenv.hostPlatform.isStatic)
```
