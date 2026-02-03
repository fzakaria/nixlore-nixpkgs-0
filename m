From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: move NIX_LDFLAGS into env for structuredAttrs (a-k)
Date: Tue, 03 Feb 2026 00:14:49 +0000
Message-ID: <485489.rc2756547048@nixpkgs.nixlore.dev>
In-Reply-To: <485489.patch.7b6003b3c848@nixpkgs.nixlore.dev>
References: <485489@nixpkgs.nixlore.dev> <485489.patch.7b6003b3c848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485489#discussion_r2756547048
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -46,13 +46,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      NIX_CFLAGS_COMPILE = toString [
> +        "-Wno-old-style-cast"
> +        "-Wno-error"
> +        "-D__BIG_ENDIAN__=${if stdenv.hostPlatform.isBigEndian then "1" else "0"}"
> +      ];
> +    }
> +    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +      NIX_LDFLAGS = "-rpath ${libargon2}/lib";

```suggestion
      NIX_LDFLAGS = toString [
        "-rpath"
        "${libargon2}/lib"
      ];
```
