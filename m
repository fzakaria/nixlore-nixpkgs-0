From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.{pg_graphql,pg_search}: update, switch to cargo-pgrx 0.19
Date: Sat, 03 Oct 2026 15:53:54 +0000
Message-ID: <567639.c5970790493@nixpkgs.nixlore.dev>
In-Reply-To: <567639@nixpkgs.nixlore.dev>
References: <567639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567639#issuecomment-5970790493
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567639`
Commit: `ac25804203ccd857763bcde0962033610d663723`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- postgresql19Packages.pg_graphql
- postgresql19Packages.pg_search

  :white_check_mark: 9 packages built:

- postgresql14Packages.pg_graphql
- postgresql15Packages.pg_graphql
- postgresql15Packages.pg_search
- postgresql16Packages.pg_graphql
- postgresql16Packages.pg_search
- postgresql17Packages.pg_graphql
- postgresql17Packages.pg_search
- postgresqlPackages.pg_graphql (postgresql18Packages.pg_graphql)
- postgresqlPackages.pg_search (postgresql18Packages.pg_search)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- postgresql19Packages.pg_graphql
- postgresql19Packages.pg_search

  :white_check_mark: 9 packages built:

- postgresql14Packages.pg_graphql
- postgresql15Packages.pg_graphql
- postgresql15Packages.pg_search
- postgresql16Packages.pg_graphql
- postgresql16Packages.pg_search
- postgresql17Packages.pg_graphql
- postgresql17Packages.pg_search
- postgresqlPackages.pg_graphql (postgresql18Packages.pg_graphql)
- postgresqlPackages.pg_search (postgresql18Packages.pg_search)

---

postgresql19Packages.pg_graphql
<pre>2026-10-03 15:52:35.925 GMT [107] LOG:  database system is ready to accept connections
 done
server started
2026-10-03 15:52:36.026 GMT [117] ERROR:  role &quot;nixbld&quot; already exists
2026-10-03 15:52:36.026 GMT [117] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-10-03 15:52:36.027 GMT [107] LOG:  received fast shutdown request
2026-10-03 15:52:36.029 GMT [107] LOG:  aborting any active transactions
2026-10-03 15:52:36.030 GMT [107] LOG:  background worker &quot;logical replication launcher&quot; (PID 115) exited with exit code 1
2026-10-03 15:52:36.032 GMT [110] LOG:  shutting down
2026-10-03 15:52:36.033 GMT [110] LOG:  checkpoint starting: shutdown fast
2026-10-03 15:52:36.042 GMT [110] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.003 s, total=0.010 s; sync files=2, longest=0.002 s, average=0.002 s; distance=0 kB, estimate=0 kB; lsn=0/0174EC90, redo lsn=0/0174EC90
2026-10-03 15:52:36.053 GMT [107] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/nv2y8wxqy341351l8s60hl3hk42ln64y-pg_config/bin/pg_config
    Building extension with features  pg19
     Running command &quot;/nix/store/gmgfpzc0w2pgby0lmq9r88m39albiyfw-cargo-1.98.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--release&quot; &quot;--features&quot; &quot; pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;32&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_graphql&#x27; does not contain this feature: pg19
help: there are similarly named features: pg14, pg15, pg16, pg17, pg18</pre>

postgresql19Packages.pg_search
<pre>2026-10-03 15:52:37.519 GMT [111] LOG:  database system is ready to accept connections
 done
server started
2026-10-03 15:52:37.597 GMT [121] ERROR:  role &quot;nixbld&quot; already exists
2026-10-03 15:52:37.597 GMT [121] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-10-03 15:52:37.599 GMT [111] LOG:  received fast shutdown request
2026-10-03 15:52:37.600 GMT [111] LOG:  aborting any active transactions
2026-10-03 15:52:37.602 GMT [111] LOG:  background worker &quot;logical replication launcher&quot; (PID 119) exited with exit code 1
2026-10-03 15:52:37.602 GMT [114] LOG:  shutting down
2026-10-03 15:52:37.603 GMT [114] LOG:  checkpoint starting: shutdown fast
2026-10-03 15:52:37.611 GMT [114] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.003 s, total=0.010 s; sync files=2, longest=0.002 s, average=0.002 s; distance=0 kB, estimate=0 kB; lsn=0/0174EC90, redo lsn=0/0174EC90
2026-10-03 15:52:37.622 GMT [111] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/nv2y8wxqy341351l8s60hl3hk42ln64y-pg_config/bin/pg_config
    Building extension with features  deferred_wal pg19
     Running command &quot;/nix/store/gmgfpzc0w2pgby0lmq9r88m39albiyfw-cargo-1.98.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--package&quot; &quot;pg_search&quot; &quot;--release&quot; &quot;--features&quot; &quot; deferred_wal pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;32&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_search&#x27; does not contain this feature: pg19
help: there are similarly named features: pg15, pg16, pg17, pg18</pre>

---

postgresql19Packages.pg_graphql
<pre>2026-10-03 15:52:36.051 GMT [105] LOG:  database system is ready to accept connections
 done
server started
2026-10-03 15:52:36.139 GMT [115] ERROR:  role &quot;nixbld&quot; already exists
2026-10-03 15:52:36.139 GMT [115] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-10-03 15:52:36.141 GMT [105] LOG:  received fast shutdown request
2026-10-03 15:52:36.141 GMT [105] LOG:  aborting any active transactions
2026-10-03 15:52:36.144 GMT [105] LOG:  background worker &quot;logical replication launcher&quot; (PID 113) exited with exit code 1
2026-10-03 15:52:36.144 GMT [108] LOG:  shutting down
2026-10-03 15:52:36.144 GMT [108] LOG:  checkpoint starting: shutdown fast
2026-10-03 15:52:36.145 GMT [108] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.002 s; sync files=2, longest=0.001 s, average=0.001 s; distance=0 kB, estimate=0 kB; lsn=0/0174ECC8, redo lsn=0/0174ECC8
2026-10-03 15:52:36.156 GMT [105] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/ygyi8qfbla6dbidhq2kmsfvmj3605avs-pg_config/bin/pg_config
    Building extension with features  pg19
     Running command &quot;/nix/store/4xg2np6a2m3ff0camgca44rb5h8g71nl-cargo-1.98.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--release&quot; &quot;--features&quot; &quot; pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;20&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_graphql&#x27; does not contain this feature: pg19
help: there are similarly named features: pg14, pg15, pg16, pg17, pg18</pre>

postgresql19Packages.pg_search
<pre>2026-10-03 15:52:39.024 GMT [109] LOG:  database system is ready to accept connections
 done
server started
2026-10-03 15:52:39.115 GMT [119] ERROR:  role &quot;nixbld&quot; already exists
2026-10-03 15:52:39.115 GMT [119] STATEMENT:  CREATE ROLE nixbld SUPERUSER CREATEDB CREATEROLE INHERIT LOGIN NOREPLICATION NOBYPASSRLS;
createuser: error: creation of new role failed: ERROR:  role &quot;nixbld&quot; already exists
waiting for server to shut down....2026-10-03 15:52:39.118 GMT [109] LOG:  received fast shutdown request
2026-10-03 15:52:39.118 GMT [109] LOG:  aborting any active transactions
2026-10-03 15:52:39.120 GMT [109] LOG:  background worker &quot;logical replication launcher&quot; (PID 117) exited with exit code 1
2026-10-03 15:52:39.121 GMT [112] LOG:  shutting down
2026-10-03 15:52:39.121 GMT [112] LOG:  checkpoint starting: shutdown fast
2026-10-03 15:52:39.122 GMT [112] LOG:  checkpoint complete: shutdown fast: wrote 0 buffers (0.0%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.002 s; sync files=2, longest=0.001 s, average=0.001 s; distance=0 kB, estimate=0 kB; lsn=0/0174ECC8, redo lsn=0/0174ECC8
2026-10-03 15:52:39.131 GMT [109] LOG:  database system is shut down
 done
server stopped
       Using PgConfig(&quot;pg19&quot;) and `pg_config` from /nix/store/ygyi8qfbla6dbidhq2kmsfvmj3605avs-pg_config/bin/pg_config
    Building extension with features  deferred_wal pg19
     Running command &quot;/nix/store/4xg2np6a2m3ff0camgca44rb5h8g71nl-cargo-1.98.1/bin/cargo&quot; &quot;rustc&quot; &quot;--lib&quot; &quot;--package&quot; &quot;pg_search&quot; &quot;--release&quot; &quot;--features&quot; &quot; deferred_wal pg19&quot; &quot;--no-default-features&quot; &quot;--message-format=json-render-diagnostics&quot; &quot;--frozen&quot; &quot;-j&quot; &quot;20&quot; &quot;--&quot; &quot;-C&quot; &quot;link-arg=-Wl,--no-gc-sections&quot;
error: the package &#x27;pg_search&#x27; does not contain this feature: pg19
help: there are similarly named features: pg15, pg16, pg17, pg18</pre>
