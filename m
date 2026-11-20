From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlpage: fix build with system libraries
Date: Fri, 20 Nov 2026 20:31:09 +0000
Message-ID: <589359.rc4647350758@nixpkgs.nixlore.dev>
In-Reply-To: <589359.patch.fca714e7f659@nixpkgs.nixlore.dev>
References: <589359@nixpkgs.nixlore.dev> <589359.patch.fca714e7f659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589359#discussion_r4647350758
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlpage/package.nix b/pkgs/by-name/sq/sqlpage/package.nix
> @@ -30,6 +31,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # sqlx opens its shared in-memory database as "file:sqlx-in-memory-N" without
> +  # SQLITE_OPEN_URI. The bundled SQLite is built with SQLITE_USE_URI and parses
> +  # the URI anyway; the system SQLite doesn't, so every pooled connection gets
> +  # its own empty database.
> +  postPatch = ''
> +    substituteInPlace $cargoDepsCopy/*/sqlx-core-oldapi-*/src/sqlite/connection/establish.rs \
> +      --replace-fail 'flags |= SQLITE_OPEN_MEMORY;' 'flags |= SQLITE_OPEN_MEMORY | libsqlite3_sys::SQLITE_OPEN_URI;'
> +  '';

seems like this was fixed in sqlx but never ported to sqlx-oldapi :: https://github.com/launchbadge/sqlx/pull/3289

we are working on migrating back to sqlx upstream here :: https://github.com/sqlpage/SQLPage/pull/1604
