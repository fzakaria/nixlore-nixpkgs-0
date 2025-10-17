From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lincity: fix darwin
Date: Fri, 17 Oct 2025 03:36:30 +0000
Message-ID: <452710.rc2438215146@nixpkgs.nixlore.dev>
In-Reply-To: <452710.rc2438021779@nixpkgs.nixlore.dev>
References: <452710@nixpkgs.nixlore.dev> <452710.rc2438021779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452710#discussion_r2438215146
X-GitHub-Login: iedame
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

Done, thank you!
