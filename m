From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Wed, 08 Apr 2026 19:04:25 +0000
Message-ID: <501943.rc3053576918@nixpkgs.nixlore.dev>
In-Reply-To: <501943.patch.c2c2e67f864d@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.patch.c2c2e67f864d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3053576918
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
> @@ -1,14 +1,18 @@
> [...]
>    libmysqlclient,
> +  libpq,
> +  openssl,
>    makeBinaryWrapper,
>    lib,
>    nix-update-script,
>    nixosTests,
> +  dbBackend ? "mysql",

I recommend that you add references to the PostgreSQL and MySQL versions as `syncstorage-rs-mysql` and `syncstorage-rs-pgsql` in `pkgs/top-level/all-packages.nix`:

```nix
  syncstorage-rs-mysql = callPackage ../by-name/sy/syncstorage-rs/mysql.nix { dbBackend = "mysql"; };  # Aliased as `syncstorage-rs` for compatiblity
  syncstorage-rs-pgsql = callPackage ../by-name/sy/syncstorage-rs/pgsql.nix { dbBackend = "postgresql"; };
```
