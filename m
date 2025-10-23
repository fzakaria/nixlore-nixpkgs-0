From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 23 Oct 2025 23:53:18 +0000
Message-ID: <444225.rc2457999284@nixpkgs.nixlore.dev>
In-Reply-To: <444225.patch.61aacedd9286@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev> <444225.patch.61aacedd9286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2457999284
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -2,58 +2,101 @@
> [...]
> +    hash = "sha256-cZyiTqu5iW/cqEo42b/XnOG7hJqtQs1h2RXXL392ujA=";
> +  };
> +
> +  postPatch = ''
> +    # patch cmake to ignore absence of git submodule copy of duckdb
> +    substituteInPlace cmake/duckdb_loader.cmake \
> +      --replace-fail '"''${CMAKE_CURRENT_SOURCE_DIR}/external/duckdb"' \
> +                     '"${duckdb.src}"'

Would it be simpler to replace `external/duckdb` with a symlink to `duckdb.src`?

```sh
# The build depends on a duckdb git submodule
rm external/duckdb
ln -s ${duckdb.src} external/duckdb
```
