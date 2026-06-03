From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libtiff, fontconfig}: add missing libraries to propagatedBuildInputs
Date: Wed, 03 Jun 2026 00:50:18 +0000
Message-ID: <527320.rc3345305100@nixpkgs.nixlore.dev>
In-Reply-To: <527320.rc3344899489@nixpkgs.nixlore.dev>
References: <527320@nixpkgs.nixlore.dev> <527320.rc3344899489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527320#discussion_r3345305100
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtiff/package.nix b/pkgs/by-name/li/libtiff/package.nix
> @@ -80,14 +80,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (libwebp.override { tiffSupport = false; })
> -    xz
>      zlib
>      zstd
> +    libdeflate
> +    xz
> +    # libwebp depends on us; this will cause infinite recursion otherwise
> +    (libwebp.override { tiffSupport = false; })

What sorting? There's no such rule, I put it in the sort of "not overriden to overriden," so seems fine to me.
