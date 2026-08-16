From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipeout-rewrite: Housekeeping, fix gamecontrollerdb loading
Date: Sun, 16 Aug 2026 19:17:27 +0000
Message-ID: <553379.rc3792613411@nixpkgs.nixlore.dev>
In-Reply-To: <553379.patch.96a35f72f24c@nixpkgs.nixlore.dev>
References: <553379@nixpkgs.nixlore.dev> <553379.patch.96a35f72f24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553379#discussion_r3792613411
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wipeout-rewrite/package.nix b/pkgs/by-name/wi/wipeout-rewrite/package.nix
> @@ -34,29 +42,53 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> -  enableParallelBuilding = true;
> +  postPatch =
> +    # Don't rely on sdl2-config (gives issues with strictDeps & cross)
> +    ''
> +      substituteInPlace Makefile \
> +        --replace-fail 'sdl2-config' 'pkg-config sdl2'

Oops, for cross:

```suggestion
        --replace-fail 'sdl2-config' "$PKG_CONFIG sdl2"
```
