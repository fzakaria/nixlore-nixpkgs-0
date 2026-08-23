From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptvnator: electron_41 -> electron_43
Date: Sun, 23 Aug 2026 21:56:57 +0000
Message-ID: <555320.rc3839703200@nixpkgs.nixlore.dev>
In-Reply-To: <555320.rc3838911162@nixpkgs.nixlore.dev>
References: <555320@nixpkgs.nixlore.dev> <555320.rc3838911162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555320#discussion_r3839703200
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -26,11 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # better-sqlite3 13.0.3 is needed to build against Electron 43; hand-ported
> +  # because upstream's equivalent commit doesn't apply to the v0.22.0 manifests.
> +  patches = [ ./better-sqlite3-13.patch ];
> +
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
> +    # apply the same manifest/lockfile patch so deps resolve against better-sqlite3 13
> +    patches = [ ./better-sqlite3-13.patch ];

ahh, nice. applied now.
