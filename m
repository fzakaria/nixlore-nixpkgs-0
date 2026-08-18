From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.4.4 -> 3.5.0
Date: Tue, 18 Aug 2026 21:27:55 +0000
Message-ID: <552582.rc3808059064@nixpkgs.nixlore.dev>
In-Reply-To: <552582.patch.1d337c342efb@nixpkgs.nixlore.dev>
References: <552582@nixpkgs.nixlore.dev> <552582.patch.1d337c342efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552582#discussion_r3808059064
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
> @@ -105,13 +108,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        ]
> +        # This test assumes that every Linux libc provides glibc malloc stats.
> +        ++ lib.optional stdenv.hostPlatform.isMusl "misc-coverage"
> +        # These require a native compiler and dynamic interposition.
> +        ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +          "link-dest-symlink-enotsup"
> +          "partial-protected-regular-retry-linux"
> +        ]

is this bit tested? My assumption is that checkPhase is not enabled in cross
