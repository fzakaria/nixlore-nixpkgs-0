From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] treewide: move NIX_LDFLAGS into env for structuredAttrs (l-o)
Date: Sat, 07 Feb 2026 00:40:17 +0000
Message-ID: <486055.rc2776549521@nixpkgs.nixlore.dev>
In-Reply-To: <486055.patch.d0c694afce97@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev> <486055.patch.d0c694afce97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055#discussion_r2776549521
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdiscid/package.nix b/pkgs/by-name/li/libdiscid/package.nix
> @@ -23,7 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-lGq2iGt7c4h8HntEPeQcd7X+IykRLm0kvjrLswRWSSs=";
>    };
>  
> -  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework CoreFoundation -framework IOKit";
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    NIX_LDFLAGS = "-framework CoreFoundation -framework IOKit";

Nit because you made similar changes in this and the previous PR:
```suggestion
    NIX_LDFLAGS = toString [
      "-framework"
      "CoreFoundation"
      "-framework"
      "IOKit"
    ];
```
