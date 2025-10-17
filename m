From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lincity: fix darwin
Date: Fri, 17 Oct 2025 02:07:43 +0000
Message-ID: <452710.rc2438021779@nixpkgs.nixlore.dev>
In-Reply-To: <452710.patch.53bae333c58e@nixpkgs.nixlore.dev>
References: <452710@nixpkgs.nixlore.dev> <452710.patch.53bae333c58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452710#discussion_r2438021779
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
> @@ -66,6 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      sed -e 's@\[MPS_INFO_CHARS\]@[MPS_INFO_CHARS+8]@' -i mps.c -i mps.h
> +
> +    ${lib.optionalString stdenv.isDarwin ''

```suggestion
    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
```
