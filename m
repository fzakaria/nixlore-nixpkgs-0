From: "CrumblyLiquid" <CrumblyLiquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/firefox-syncserver: Crashes with Access denied for user 'firefox-syncserver'@'localhost'
Date: Sat, 25 Oct 2025 18:18:46 +0000
Message-ID: <455602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455602
X-GitHub-Login: CrumblyLiquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to setup the `firefox-syncserver` service, it will build
successfully but then will panic with `Access denied for user 'firefox-syncserver'@'localhost'`

### Steps to reproduce

I used the following configuration:
```
{ config, lib, pkgs, ... }: {
  services.mysql.package = pkgs.mariadb;

  services.firefox-syncserver = {
    enable = true;
    secrets = config.sops.secrets."firefox_syncserver/SYNC_MASTER_SECRET".path;

    settings = {
      port = 9700;
    };

    singleNode = {
      enable = true;
      hostname = "my.ffsync.hostname.example";
      enableTLS = true;
      enableNginx = true;
    };
  };
}
```
My MariaDB users output looks like this:
```
MariaDB [(none)]> SELECT user,host,plugin,password FROM mysql.user;
+--------------------+-----------+-----------------------+----------+
| User               | Host      | plugin                | Password |
+--------------------+-----------+-----------------------+----------+
| mariadb.sys        | localhost | mysql_native_password |          |
| root               | localhost | mysql_native_password | invalid  |
| mysql              | localhost | mysql_native_password | invalid  |
| PUBLIC             |           |                       |          |
|                    | localhost |                       |          |
|                    | plasma    |                       |          |
| firefox-syncserver | localhost | unix_socket           |          |
+--------------------+-----------+-----------------------+----------+
MariaDB [(none)]> SHOW DATABASES;
+--------------------+
| Database           |
+--------------------+
| firefox_syncserver |
| information_schema |
| mysql              |
| performance_schema |
| sys                |
| test               |
+--------------------+
MariaDB [(none)]> SHOW FULL TABLES FROM firefox_syncserver;
+------------------------------+------------+
| Tables_in_firefox_syncserver | Table_type |
+------------------------------+------------+
| __diesel_schema_migrations   | BASE TABLE |
| batch_upload_items           | BASE TABLE |
| batch_uploads                | BASE TABLE |
| bso                          | BASE TABLE |
| collections                  | BASE TABLE |
| user_collections             | BASE TABLE |
+------------------------------+------------+
```
### Expected behaviour

It should successfully connect to the database with the provided user.

### Screenshots

_No response_

### Relevant log output
```console
Oct 25 19:49:45 plasma systemd[1]: Started firefox-syncserver.service.
Oct 25 19:49:45 plasma syncserver[57179]: thread 'main' panicked at /build/source/syncserver/src/tokenserver/mod.rs:95:14:
Oct 25 19:49:45 plasma syncserver[57179]: Failed to init Tokenserver pool: DbError { kind: Sql(SqlError { kind: DieselConnection(CouldntSetupConfiguration(DatabaseError(Unknown, "Access denied for>
Oct 25 19:49:45 plasma syncserver[57179]:    1: tokenserver_db::pool::run_embedded_migrations
Oct 25 19:49:45 plasma syncserver[57179]:    2: <tokio::runtime::blocking::task::BlockingTask<T> as core::future::future::Future>::poll
Oct 25 19:49:45 plasma syncserver[57179]:    3: tokio::runtime::task::core::Core<T,S>::poll
Oct 25 19:49:45 plasma syncserver[57179]:    4: tokio::runtime::task::harness::Harness<T,S>::poll
Oct 25 19:49:45 plasma syncserver[57179]:    5: std::sys::backtrace::__rust_begin_short_backtrace
Oct 25 19:49:45 plasma syncserver[57179]:    6: core::ops::function::FnOnce::call_once{{vtable.shim}}
Oct 25 19:49:45 plasma syncserver[57179]:    7: std::sys::pal::unix::thread::Thread::new::thread_start
Oct 25 19:49:45 plasma syncserver[57179]:    8: start_thread
Oct 25 19:49:45 plasma syncserver[57179]:    9: __clone
Oct 25 19:49:45 plasma syncserver[57179]:  }), status: 500, backtrace:    0: <syncserver_db_common::error::SqlError as core::convert::From<diesel::result::ConnectionError>>::from
Oct 25 19:49:45 plasma syncserver[57179]:    1: tokenserver_db::pool::run_embedded_migrations
Oct 25 19:49:45 plasma syncserver[57179]:    2: <tokio::runtime::blocking::task::BlockingTask<T> as core::future::future::Future>::poll
Oct 25 19:49:45 plasma syncserver[57179]:    3: tokio::runtime::task::core::Core<T,S>::poll
Oct 25 19:49:45 plasma syncserver[57179]:    4: tokio::runtime::task::harness::Harness<T,S>::poll
Oct 25 19:49:45 plasma syncserver[57179]:    5: std::sys::backtrace::__rust_begin_short_backtrace
Oct 25 19:49:45 plasma syncserver[57179]:    6: core::ops::function::FnOnce::call_once{{vtable.shim}}
Oct 25 19:49:45 plasma syncserver[57179]:    7: std::sys::pal::unix::thread::Thread::new::thread_start
Oct 25 19:49:45 plasma syncserver[57179]:    8: start_thread
Oct 25 19:49:45 plasma syncserver[57179]:    9: __clone
Oct 25 19:49:45 plasma syncserver[57179]:  }
Oct 25 19:49:45 plasma syncserver[57179]: note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Oct 25 19:49:45 plasma systemd[1]: firefox-syncserver.service: Main process exited, code=exited, status=101/n/a
Oct 25 19:49:45 plasma systemd[1]: firefox-syncserver.service: Failed with result 'exit-code'.
Oct 25 19:49:45 plasma systemd[1]: firefox-syncserver.service: Consumed 336ms CPU time, 47.6M memory peak, 21.3M read from disk, 594B incoming IP traffic, 465B outgoing IP traffic.
```
### Additional context

Additionally if you set `database.user = "ffsync";` the `firefox-syncserver.service` will fail right at the start with
```
Oct 25 20:11:05 plasma systemd[1]: Started firefox-syncserver.service.
Oct 25 20:11:05 plasma syncserver[61468]: thread 'main' panicked at syncserver/src/main.rs:61:55:
Oct 25 20:11:05 plasma syncserver[61468]: called `Result::unwrap()` on an `Err` value: ApiError { kind: Db(DbError { kind: Mysql(SqlError { kind: DieselConnection(BadConnection("Access denied for user 'ffsync'@'localhost'")), status: 500, backtrace:    0: <syncserver_db_common::error::SqlError as core::convert::From<diesel::result::ConnectionError>>::from
Oct 25 20:11:05 plasma syncserver[61468]:    1: syncstorage_mysql::pool::MysqlDbPool::new
Oct 25 20:11:05 plasma syncserver[61468]:    2: syncserver::main::{{closure}}
Oct 25 20:11:05 plasma syncserver[61468]:    3: std::thread::local::LocalKey<T>::with
Oct 25 20:11:05 plasma syncserver[61468]:    4: tokio::runtime::scheduler::current_thread::Context::enter
Oct 25 20:11:05 plasma syncserver[61468]:    5: tokio::runtime::context::scoped::Scoped<T>::set
Oct 25 20:11:05 plasma syncserver[61468]:    6: tokio::runtime::scheduler::current_thread::CoreGuard::block_on
Oct 25 20:11:05 plasma syncserver[61468]:    7: tokio::runtime::context::runtime::enter_runtime
Oct 25 20:11:05 plasma syncserver[61468]:    8: tokio::runtime::runtime::Runtime::block_on
Oct 25 20:11:05 plasma syncserver[61468]:    9: syncserver::main
Oct 25 20:11:05 plasma syncserver[61468]:   10: std::sys::backtrace::__rust_begin_short_backtrace
Oct 25 20:11:05 plasma syncserver[61468]:   11: std::rt::lang_start::{{closure}}
Oct 25 20:11:05 plasma syncserver[61468]:   12: std::rt::lang_start_internal
Oct 25 20:11:05 plasma syncserver[61468]:   13: main
Oct 25 20:11:05 plasma syncserver[61468]:   14: __libc_start_call_main
Oct 25 20:11:05 plasma syncserver[61468]:   15: __libc_start_main_alias_1
Oct 25 20:11:05 plasma syncserver[61468]:   16: _start
Oct 25 20:11:05 plasma syncserver[61468]:  }), status: 500, backtrace:    0: <syncstorage_mysql::error::DbError as core::convert::From<syncstorage_mysql::error::DbErrorKind>>::from
Oct 25 20:11:05 plasma syncserver[61468]:    1: syncstorage_mysql::pool::MysqlDbPool::new
Oct 25 20:11:05 plasma syncserver[61468]:    2: syncserver::main::{{closure}}
Oct 25 20:11:05 plasma syncserver[61468]:    3: std::thread::local::LocalKey<T>::with
Oct 25 20:11:05 plasma syncserver[61468]:    4: tokio::runtime::scheduler::current_thread::Context::enter
Oct 25 20:11:05 plasma syncserver[61468]:    5: tokio::runtime::context::scoped::Scoped<T>::set
Oct 25 20:11:05 plasma syncserver[61468]:    6: tokio::runtime::scheduler::current_thread::CoreGuard::block_on
Oct 25 20:11:05 plasma syncserver[61468]:    7: tokio::runtime::context::runtime::enter_runtime
Oct 25 20:11:05 plasma syncserver[61468]:    8: tokio::runtime::runtime::Runtime::block_on
Oct 25 20:11:05 plasma syncserver[61468]:    9: syncserver::main
Oct 25 20:11:05 plasma syncserver[61468]:   10: std::sys::backtrace::__rust_begin_short_backtrace
Oct 25 20:11:05 plasma syncserver[61468]:   11: std::rt::lang_start::{{closure}}
Oct 25 20:11:05 plasma syncserver[61468]:   12: std::rt::lang_start_internal
Oct 25 20:11:05 plasma syncserver[61468]:   13: main
Oct 25 20:11:05 plasma syncserver[61468]:   14: __libc_start_call_main
Oct 25 20:11:05 plasma syncserver[61468]:   15: __libc_start_main_alias_1
Oct 25 20:11:05 plasma syncserver[61468]:   16: _start
Oct 25 20:11:05 plasma syncserver[61468]:  }), backtrace:    0: <syncstorage_mysql::error::DbError as core::convert::From<syncstorage_mysql::error::DbErrorKind>>::from
Oct 25 20:11:05 plasma syncserver[61468]:    1: syncstorage_mysql::pool::MysqlDbPool::new
Oct 25 20:11:05 plasma syncserver[61468]:    2: syncserver::main::{{closure}}
Oct 25 20:11:05 plasma syncserver[61468]:    3: std::thread::local::LocalKey<T>::with
Oct 25 20:11:05 plasma syncserver[61468]:    4: tokio::runtime::scheduler::current_thread::Context::enter
Oct 25 20:11:05 plasma syncserver[61468]:    5: tokio::runtime::context::scoped::Scoped<T>::set
Oct 25 20:11:05 plasma syncserver[61468]:    6: tokio::runtime::scheduler::current_thread::CoreGuard::block_on
Oct 25 20:11:05 plasma syncserver[61468]:    7: tokio::runtime::context::runtime::enter_runtime
Oct 25 20:11:05 plasma syncserver[61468]:    8: tokio::runtime::runtime::Runtime::block_on
Oct 25 20:11:05 plasma syncserver[61468]:    9: syncserver::main
Oct 25 20:11:05 plasma syncserver[61468]:   10: std::sys::backtrace::__rust_begin_short_backtrace
Oct 25 20:11:05 plasma syncserver[61468]:   11: std::rt::lang_start::{{closure}}
Oct 25 20:11:05 plasma syncserver[61468]:   12: std::rt::lang_start_internal
Oct 25 20:11:05 plasma syncserver[61468]:   13: main
Oct 25 20:11:05 plasma syncserver[61468]:   14: __libc_start_call_main
Oct 25 20:11:05 plasma syncserver[61468]:   15: __libc_start_main_alias_1
Oct 25 20:11:05 plasma syncserver[61468]:   16: _start
Oct 25 20:11:05 plasma syncserver[61468]: , status: 500 }
Oct 25 20:11:05 plasma syncserver[61468]: note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Oct 25 20:11:05 plasma systemd[1]: firefox-syncserver.service: Main process exited, code=exited, status=101/n/a
Oct 25 20:11:05 plasma systemd[1]: firefox-syncserver.service: Failed with result 'exit-code'.
Oct 25 20:11:05 plasma systemd[1]: firefox-syncserver.service: Consumed 56ms CPU time, 7.9M memory peak, 2.5M read from disk.
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`

### Notify maintainers

There are no maintainers :(

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455602
