From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Thu, 21 May 2026 16:51:15 +0000
Message-ID: <522703.rc3282894626@nixpkgs.nixlore.dev>
In-Reply-To: <522703.r4338923191@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev> <522703.r4338923191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#discussion_r3282894626
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/serve.nix b/pkgs/build-support/node/fetch-pnpm-deps/serve.nix
> @@ -35,6 +37,12 @@ writeShellApplication {
> [...]
>      chmod -R +w "$storePath"
> 
> +    # Reconstruct the SQLite database from the SQL dump if needed.
> +    if [ -f "$storePath/v11/index.db.sql" ] && [ ! -f "$storePath/v11/index.db" ]; then
> +      sqlite3 "$storePath/v11/index.db" < "$storePath/v11/index.db.sql"
> +      rm "$storePath/v11/index.db.sql"
> +    fi
> +

Only pnpm 11 has this database and serve got removed from pnpm 11 (currently we just mark it broken for `lib.versionAtLeast pnpm.version "11"`, but we should probably deprecate it for all versions after the branch off)
```suggestion
```
