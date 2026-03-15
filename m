From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Disable gnutls for userOnly for smaller binaries and work around link error
Date: Sun, 15 Mar 2026 08:39:28 +0000
Message-ID: <499871.rc2936452178@nixpkgs.nixlore.dev>
In-Reply-To: <499871.patch.dc00c4937cae@nixpkgs.nixlore.dev>
References: <499871@nixpkgs.nixlore.dev> <499871.patch.dc00c4937cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499871#discussion_r2936452178
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -178,12 +178,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  # gnutls is required for crypto support (luks) in qemu-img
>    buildInputs = [
>      glib
> -    gnutls
> -    zlib
>    ]
> +  ++ lib.optionals (!userOnly) [ gnutls ]
> +  ++ [ zlib ]

Are you going to clean up this rebuild avoidance on staging?
