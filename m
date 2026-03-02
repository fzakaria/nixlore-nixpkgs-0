From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: 2.6.1 -> 3.0.4
Date: Mon, 02 Mar 2026 12:32:53 +0000
Message-ID: <492466.c3984123297@nixpkgs.nixlore.dev>
In-Reply-To: <492466@nixpkgs.nixlore.dev>
References: <492466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492466#issuecomment-3984123297
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also seems that it does not actually run and stacktraces at startup.

```
Mar 02 06:55:16 surrealdb systemd[1]: Started A scalable, distributed, collaborative, document-graph database, for the realtime web.
Mar 02 06:55:16 surrealdb surreal[494]:  .d8888b.                                             888 8888888b.  888888b.
Mar 02 06:55:16 surrealdb surreal[494]: d88P  Y88b                                            888 888  'Y88b 888  '88b
Mar 02 06:55:16 surrealdb surreal[494]: Y88b.                                                 888 888    888 888  .88P
Mar 02 06:55:16 surrealdb surreal[494]:  'Y888b.   888  888 888d888 888d888  .d88b.   8888b.  888 888    888 8888888K.
Mar 02 06:55:16 surrealdb surreal[494]:     'Y88b. 888  888 888P'   888P'   d8P  Y8b     '88b 888 888    888 888  'Y88b
Mar 02 06:55:16 surrealdb surreal[494]:       '888 888  888 888     888     88888888 .d888888 888 888    888 888    888
Mar 02 06:55:16 surrealdb surreal[494]: Y88b  d88P Y88b 888 888     888     Y8b.     888  888 888 888  .d88P 888   d88P
Mar 02 06:55:16 surrealdb surreal[494]:  'Y8888P'   'Y88888 888     888      'Y8888  'Y888888 888 8888888P'  8888888P'
Mar 02 06:55:16 surrealdb surreal[494]: 2026-03-02T11:55:16.271822Z  INFO surrealdb_server::env: Running 3.0.1 for linux on x86_64
Mar 02 06:55:16 surrealdb surreal[494]: 2026-03-02T11:55:16.271894Z  INFO surrealdb::core::kvs::ds: Starting kvs store at absolute path rocksdb:/var/lib/surrealdb
Mar 02 06:55:16 surrealdb surreal[494]: 2026-03-02T11:55:16.272837Z  INFO surrealdb::core::kvs::rocksdb: Background thread count: 8
Mar 02 06:55:16 surrealdb surreal[494]: 2026-03-02T11:55:16.273607Z  INFO surrealdb::core::kvs::rocksdb: Maximum background jobs count: 16
Mar 02 06:55:16 surrealdb surreal[494]: 2026-03-02T11:55:16.273619Z  INFO surrealdb::core::kvs::rocksdb: Maximum number of open files: 1024
Mar 02 06:55:16 surrealdb surreal[494]: 2026-03-02T11:55:16.273622Z  INFO surrealdb::core::kvs::rocksdb: Number of log files to keep: 10
Mar 02 06:55:16 surrealdb surreal[494]: 2026-03-02T11:55:16.273624Z  INFO surrealdb::core::kvs::rocksdb: Target file size for compaction: 67108864
Mar 02 06:55:16 surrealdb surreal[494]: 2026-03-02T11:55:16.273626Z  INFO surrealdb::core::kvs::rocksdb: Target file size compaction multiplier: 2
Mar 02 06:55:16 surrealdb surreal[494]: 2026-03-02T11:55:16.273628Z  INFO surrealdb::core::kvs::rocksdb: Number of files to trigger compaction: 4
Mar 02 06:55:16 surrealdb surreal[494]: thread 'main' (494) panicked at /build/surrealdb-3.0.1-vendor/sysinfo-0.37.2/src/unix/linux/system.rs:645:9:
Mar 02 06:55:16 surrealdb surreal[494]: You need to call System::refresh_memory before trying to get cgroup limits!
Mar 02 06:55:16 surrealdb surreal[494]: note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Mar 02 06:55:17 surrealdb systemd[1]: surrealdb.service: Main process exited, code=dumped, status=6/ABRT
Mar 02 06:55:17 surrealdb systemd[1]: surrealdb.service: Failed with result 'core-dump'.
```
