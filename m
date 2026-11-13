From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: add aws-lc and zstd to fix build
Date: Fri, 13 Nov 2026 19:25:48 +0000
Message-ID: <587736.rc4567654140@nixpkgs.nixlore.dev>
In-Reply-To: <587736.patch.e49c3aa97e43@nixpkgs.nixlore.dev>
References: <587736@nixpkgs.nixlore.dev> <587736.patch.e49c3aa97e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587736#discussion_r4567654140
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
> @@ -22,7 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +  buildInputs = [
> +    aws-lc
> +    zstd
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      libiconv

This is now in stdenv, we can drop it.
