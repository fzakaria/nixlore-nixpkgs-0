From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadowsocks-libev: fix compilation with GCC 13
Date: Mon, 12 Oct 2026 06:56:03 +0000
Message-ID: <573017.rc4245365982@nixpkgs.nixlore.dev>
In-Reply-To: <573017.patch.1e860404992e@nixpkgs.nixlore.dev>
References: <573017@nixpkgs.nixlore.dev> <573017.patch.1e860404992e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573017#discussion_r4245365982
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadowsocks-libev/package.nix b/pkgs/by-name/sh/shadowsocks-libev/package.nix
> @@ -28,12 +28,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    # Fix compilation with GCC 13.
> +    (fetchpatch {
> +      url = "https://github.com/shadowsocks/shadowsocks-c/commit/59a6aca7597c46cd1d079631d3061d952fbd0d6e.patch";
> +      hash = "sha256-g9+sspt98GHFa0QMIyxtvVrGgCVjuyU7gw9v65i/i4A=";
> +    })

Please use `fetchpatch2`, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#fetching-patches

```suggestion
    (fetchpatch2 {
      name = "Fix-build-with-gcc13.patch";
      url = "https://github.com/shadowsocks/shadowsocks-c/commit/59a6aca7597c46cd1d079631d3061d952fbd0d6e.patch?full_index=1";
      hash = "sha256-YWivyN9s1L7tZ8Fui7FprDQPOiX6j+1aG1D7UcLs4mA=";
    })
```
