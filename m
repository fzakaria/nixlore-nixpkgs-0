From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libtiff, fontconfig}: add missing libraries to propagatedBuildInputs
Date: Tue, 02 Jun 2026 22:45:55 +0000
Message-ID: <527320.rc3344899489@nixpkgs.nixlore.dev>
In-Reply-To: <527320.patch.30b9aa9ab81a@nixpkgs.nixlore.dev>
References: <527320@nixpkgs.nixlore.dev> <527320.patch.30b9aa9ab81a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527320#discussion_r3344899489
X-GitHub-Login: l0b0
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

Might as well keep lists sorted for easy scanning.
