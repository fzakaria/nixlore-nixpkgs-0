From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Mon, 06 Jul 2026 13:16:58 +0000
Message-ID: <538919.rc3529169968@nixpkgs.nixlore.dev>
In-Reply-To: <538919.rc3529071687@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev> <538919.rc3529071687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919#discussion_r3529169968
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -167,6 +167,13 @@ in
> [...]
>                  sqlite3 "$storePath/v11/index.db" .dump > "$storePath/v11/index.db.sql"
>                  rm "$storePath/v11/index.db"
> +                ${lib.optionalString (lib.versionAtLeast sqlite.version "3.53.0") ''
> +                  # SQLite 3.53.0 refactored code around the dump generation, that changed
> +                  # BLOB data type representations from `X'...'` to `x'...'`, breaking existing hashes.
> +                  # This change was made in http://github.com/sqlite/sqlite/commit/d2424338b05f2766034f91c03009c8f0d78bc937
> +                  # and the following command reverts the dump to the old format:
> +                  sed -i "s/,x'/,X'/g" "$storePath/v11/index.db.sql"

With this change I get a hash mismatch again, I'll debug it later, hopefully (in 4 hours) or worst case tomorrow.

```console
error: hash mismatch in fixed-output derivation '/nix/store/2df3g4kqavg0fypxm74vmmnyzxyfpn5p-your_spotify_server-pnpm-deps.drv':
           likely URL: (unknown)
            specified: sha256-eUAzQ+LV+RZs/QEb5r7l9cisBjjWU8eGMm2r9ZNXmX8=
                  got: sha256-FW8HV48OY3AdOvK9pZySCyxHnwq/le+kWw1BfWT0g50=
```
