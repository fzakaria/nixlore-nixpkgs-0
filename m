From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqrs: use system zstd
Date: Sun, 08 Nov 2026 10:17:35 +0000
Message-ID: <584865.rc4505854015@nixpkgs.nixlore.dev>
In-Reply-To: <584865.patch.e43d6ec98911@nixpkgs.nixlore.dev>
References: <584865@nixpkgs.nixlore.dev> <584865.patch.e43d6ec98911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584865#discussion_r4505854015
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pq/pqrs/package.nix b/pkgs/by-name/pq/pqrs/package.nix
> @@ -21,6 +23,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +  buildInputs = [
> +    zstd
> +  ];
> +
> +  env = {
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };

I am pretty sure this isn't needed, as this should already be set by the Cargo hooks
