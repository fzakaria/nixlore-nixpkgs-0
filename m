From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.{pg_graphql,pg_search}: update, switch to cargo-pgrx 0.19
Date: Sun, 27 Sep 2026 23:03:40 +0000
Message-ID: <567639.c5860657053@nixpkgs.nixlore.dev>
In-Reply-To: <567639@nixpkgs.nixlore.dev>
References: <567639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567639#issuecomment-5860657053
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567639`
Commit: `ac25804203ccd857763bcde0962033610d663723`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- postgresql19Packages.pg_graphql
- postgresql19Packages.pg_search

  ✅ 9 packages built:

- postgresql14Packages.pg_graphql
- postgresql17Packages.pg_graphql
- postgresql17Packages.pg_search
- postgresqlPackages.pg_graphql (postgresql18Packages.pg_graphql)
- postgresqlPackages.pg_search (postgresql18Packages.pg_search)
- postgresql16Packages.pg_graphql
- postgresql15Packages.pg_graphql
- postgresql16Packages.pg_search
- postgresql15Packages.pg_search

---

postgresql19Packages.pg_graphql
<pre>2026-09-27 22:46:19.967 GMT [107] LOG:  database system is ready to accept connections
 done
server started
2026-09-27 22:46:19.987 GMT [117] ERROR:  role &quot;nixbld&quot; already exists
2026-09-27 22:46:19.987 GMT [117] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-09-27 22:46:19.987 GMT [107] LOG:  received fast shutdown request
2026-09-27 22:46:19.988 GMT [107] LOG:  aborting any active transactions
2026-09-27 22:46:19.989 GMT [107] LOG:  background worker &quot;logical replication launcher&quot; (PID 115) exited with exit code 1
2026-09-27 22:46:19.989 GMT [110] LOG:  shutting down
2026-09-27 22:46:19.990 GMT [110] LOG:  checkpoint starting: shutdown fast
2026-09-27 22:46:20.125 GMT [110] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.002 s, total=0.137 s; sync files=2, longest=0.001 s, average=0.001 s; distance=0 kB, estimate=0 kB; lsn=0/0174EC90, redo lsn=0/0174EC90
2026-09-27 22:46:20.143 GMT [107] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/m3mppq33blx5sl44k4l4as8kwv36av2q-pg_config/bin/pg_config
    Building extension with features  pg19
     Running command &quot;/nix/store/w20n3pmhhd1av9llykxa3gd21c9jsm8l-cargo-1.98.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--release&quot; &quot;--features&quot; &quot; pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;12&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_graphql&#x27; does not contain this feature: pg19
help: there are similarly named features: pg14, pg15, pg16, pg17, pg18</pre>

postgresql19Packages.pg_search
<pre>2026-09-27 22:46:19.988 GMT [111] LOG:  database system is ready to accept connections
 done
server started
2026-09-27 22:46:20.069 GMT [121] ERROR:  role &quot;nixbld&quot; already exists
2026-09-27 22:46:20.069 GMT [121] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-09-27 22:46:20.069 GMT [111] LOG:  received fast shutdown request
2026-09-27 22:46:20.121 GMT [111] LOG:  aborting any active transactions
2026-09-27 22:46:20.123 GMT [111] LOG:  background worker &quot;logical replication launcher&quot; (PID 119) exited with exit code 1
2026-09-27 22:46:20.123 GMT [114] LOG:  shutting down
2026-09-27 22:46:20.123 GMT [114] LOG:  checkpoint starting: shutdown fast
2026-09-27 22:46:20.142 GMT [114] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.003 s, total=0.020 s; sync files=2, longest=0.002 s, average=0.002 s; distance=0 kB, estimate=0 kB; lsn=0/0174EC90, redo lsn=0/0174EC90
2026-09-27 22:46:20.147 GMT [111] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/m3mppq33blx5sl44k4l4as8kwv36av2q-pg_config/bin/pg_config
    Building extension with features  deferred_wal pg19
     Running command &quot;/nix/store/w20n3pmhhd1av9llykxa3gd21c9jsm8l-cargo-1.98.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--package&quot; &quot;pg_search&quot; &quot;--release&quot; &quot;--features&quot; &quot; deferred_wal pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;12&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_search&#x27; does not contain this feature: pg19
help: there are similarly named features: pg15, pg16, pg17, pg18</pre>
