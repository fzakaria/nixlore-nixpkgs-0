From: "hmac" <hmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: add aws-lc and zstd to fix build
Date: Sat, 14 Nov 2026 09:04:13 +0000
Message-ID: <587736.rc4572719203@nixpkgs.nixlore.dev>
In-Reply-To: <587736.rc4567654140@nixpkgs.nixlore.dev>
References: <587736@nixpkgs.nixlore.dev> <587736.rc4567654140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587736#discussion_r4572719203
X-GitHub-Login: hmac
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

Nice, have dropped it.
