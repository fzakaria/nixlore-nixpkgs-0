From: "niccogc" <niccogc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/meilisearch: meilisearch fails to get cgroup limits
Date: Thu, 11 Sep 2025 06:24:48 +0000
Message-ID: <441978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441978
X-GitHub-Login: niccogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi,

meilisearch doesn't start and exit with the following error
```
Sep 11 07:54:07 eratostene meilisearch[15851]: You need to call System::refresh_memory before trying to get cgroup limits!
```
### Steps to reproduce

I use meilisearch just for karakeep, so it is called by karakeep service in this way
```
    services.meilisearch = lib.mkIf cfg.meilisearch.enable {
      enable = true;
    };
```
### Expected behaviour

Meilisearch to start

### Screenshots

this the systemctl cat meilisearch
```
# /etc/systemd/system/meilisearch.service
[Unit]
After=network.target
Description=Meilisearch daemon

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/1lmqx2w1aggvbilg538frzvp8bqbc7n8-glibc-locales-2.40-66/lib/locale/locale-archive"
Environment="PATH=/nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin:/nix/store/bn3p3g6lsl0wa4ybrvik5rk4j5h3q7lb-findutils-4.10.0/bin:/nix/store/5ygilvgz6l47fw3x5ylb0cz1afgc3737-gnugrep-3.12/bin:/nix/store/i74283mw5bncn16i0zbz0lvvq4sn0q87-gnused-4.9/bin:/nix/store/hzfgij1agxgbgjc5gy548x7chcm9dz84-systemd-257.7/bin:/nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/sbin:/nix/store/bn3p3g6lsl0wa4ybrvik5rk4j5h3q7lb-findutils-4.10.0/sbin:/nix/store/5ygilvgz6l47fw3x5ylb0cz1afgc3737-gnugrep-3.12/sbin:/nix/store/i74283mw5bncn16i0zbz0lvvq4sn0q87-gnused-4.9/sbin:/nix/store/hzfgij1agxgbgjc5gy548x7chcm9dz84-systemd-257.7/sbin"
Environment="RUST_BACKTRACE=full"
Environment="TZDIR=/nix/store/mknxn79qjdcn3mw3vbpimqqhiqyyksgm-tzdata-2025b/share/zoneinfo"
CapabilityBoundingSet=
DynamicUser=true
ExecStart=/nix/store/bmvg47vy20nj1sxpkj0912wgvpwfnpx3-meilisearch-1.19.1/bin/meilisearch --config-file-path ${RUNTIME_DIRECTORY}/config.toml
ExecStartPre=/nix/store/s46yjc1g0pir3qkwb54xdpvfnrd2d7v8-unit-script-meilisearch-pre-start/bin/meilisearch-pre-start
LockPersonality=true
MemoryDenyWriteExecute=true
NoNewPrivileges=true
PrivateDevices=true
PrivateMounts=true
PrivateTmp=true
PrivateUsers=true
ProcSubset=pid
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ProtectProc=invisible
ProtectSystem=strict
RestrictAddressFamilies=AF_INET
RestrictAddressFamilies=AF_INET6
RestrictNamespaces=true
RestrictRealtime=true
RestrictSUIDSGID=true
RuntimeDirectory=meilisearch
RuntimeDirectoryMode=0700
StateDirectory=meilisearch
SystemCallArchitectures=native
SystemCallFilter=@system-service
SystemCallFilter=~@privileged @resources
UMask=0077
WorkingDirectory=%S/meilisearch

[Install]
WantedBy=multi-user.target
```
### Relevant log output
```console
this is the log with RUST_BACKTRACE=full

Sep 11 08:19:58 eratostene systemd[1]: Starting Meilisearch daemon...
Sep 11 08:19:58 eratostene systemd[1]: Started Meilisearch daemon.
Sep 11 08:19:58 eratostene meilisearch[19528]: thread 'main' panicked at /build/meilisearch-1.19.1-vendor/sysinfo-0.35.2/src/unix/linux/system.rs:632:9:
Sep 11 08:19:58 eratostene meilisearch[19528]: You need to call System::refresh_memory before trying to get cgroup limits!
Sep 11 08:19:58 eratostene meilisearch[19528]: stack backtrace:
Sep 11 08:19:58 eratostene meilisearch[19528]:    0:     0x563c5c685ea5 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::hc63c6f7d7797262d
Sep 11 08:19:58 eratostene meilisearch[19528]:    1:     0x563c5c6a4893 - core::fmt::write::h04a05d67612ec711
Sep 11 08:19:58 eratostene meilisearch[19528]:    2:     0x563c5c666d3f - std::io::Write::write_fmt::h4be62c3b8e193e71
Sep 11 08:19:58 eratostene meilisearch[19528]:    3:     0x563c5c685d43 - std::sys::backtrace::BacktraceLock::print::h95c07e1b0c845ee5
Sep 11 08:19:58 eratostene meilisearch[19528]:    4:     0x563c5c65e583 - std::panicking::default_hook::{{closure}}::hc99ff440027443fb
Sep 11 08:19:58 eratostene meilisearch[19528]:    5:     0x563c5c65e448 - std::panicking::default_hook::h6404ce5d3c61501f
Sep 11 08:19:58 eratostene meilisearch[19528]:    6:     0x563c5c65eaae - std::panicking::rust_panic_with_hook::h346ebaa42917f592
Sep 11 08:19:58 eratostene meilisearch[19528]:    7:     0x563c5c6866c6 - std::panicking::begin_panic_handler::{{closure}}::h0b05e73d9c1fac68
Sep 11 08:19:58 eratostene meilisearch[19528]:    8:     0x563c5c6860a9 - std::sys::backtrace::__rust_end_short_backtrace::hc30d33c93b2d1f3b
Sep 11 08:19:58 eratostene meilisearch[19528]:    9:     0x563c5c65e61d - __rustc[8ed47d4163cac052]::rust_begin_unwind
Sep 11 08:19:58 eratostene meilisearch[19528]:   10:     0x563c5aad9f40 - core::panicking::panic_fmt::h00861d2bf36d4e75
Sep 11 08:19:58 eratostene meilisearch[19528]:   11:     0x563c5b35f536 - sysinfo::common::system::System::cgroup_limits::hf0d60e55a3824c2d
Sep 11 08:19:58 eratostene meilisearch[19528]:   12:     0x563c5b14f3c8 - <meilisearch::option::MaxMemory as core::default::Default>::default::hfa1cb3fc8f63ea13
Sep 11 08:19:58 eratostene meilisearch[19528]:   13:     0x563c5aca8321 - std::sync::poison::once::Once::call_once_force::{{closure}}::h1f5f3e35e9bc1ca2
Sep 11 08:19:58 eratostene meilisearch[19528]:   14:     0x563c5aad8924 - std::sys::sync::once::futex::Once::call::hdae1060d4c619707
Sep 11 08:19:58 eratostene meilisearch[19528]:   15:     0x563c5aa471e5 - std::sync::once_lock::OnceLock<T>::initialize::h21652ef46366847f
Sep 11 08:19:58 eratostene meilisearch[19528]:   16:     0x563c5b23c87d - <meilisearch::option::IndexerOpts as clap_builder::derive::Args>::augment_args::h0065fff6f06abcd9
Sep 11 08:19:58 eratostene meilisearch[19528]:   17:     0x563c5b22f3dd - <meilisearch::option::Opt as clap_builder::derive::Args>::augment_args::h38d0aef76624e460
Sep 11 08:19:58 eratostene meilisearch[19528]:   18:     0x563c5ac66b27 - clap_builder::derive::Parser::parse::h368d11f9fdf3b3fe
Sep 11 08:19:58 eratostene meilisearch[19528]:   19:     0x563c5b1483e3 - meilisearch::option::Opt::try_build::hc467df908c0f6b9a
Sep 11 08:19:58 eratostene meilisearch[19528]:   20:     0x563c5abc8b1f - meilisearch::try_main::{{closure}}::h764fdd311bab83a1
Sep 11 08:19:58 eratostene meilisearch[19528]:   21:     0x563c5ab79ffb - tokio::task::local::LocalSet::run_until::{{closure}}::h2634fc8cbb658dad
Sep 11 08:19:58 eratostene meilisearch[19528]:   22:     0x563c5abd2adb - meilisearch::main::h0cd3582c869542b0
Sep 11 08:19:58 eratostene meilisearch[19528]:   23:     0x563c5ab50da6 - std::sys::backtrace::__rust_begin_short_backtrace::hb323f954cdcb6744
Sep 11 08:19:58 eratostene meilisearch[19528]:   24:     0x563c5ab50be1 - std::rt::lang_start::{{closure}}::h68e1b479cb68ef40
Sep 11 08:19:58 eratostene meilisearch[19528]:   25:     0x563c5c65c175 - std::rt::lang_start_internal::h8f04c0f3ec280a66
Sep 11 08:19:58 eratostene meilisearch[19528]:   26:     0x563c5abd34cd - main
Sep 11 08:19:58 eratostene meilisearch[19528]:   27:     0x7f29d722a4d8 - __libc_start_call_main
Sep 11 08:19:58 eratostene meilisearch[19528]:   28:     0x7f29d722a59b - __libc_start_main_alias_1
Sep 11 08:19:58 eratostene meilisearch[19528]:   29:     0x563c5aada505 - _start
Sep 11 08:19:58 eratostene meilisearch[19528]:   30:                0x0 - <unknown>
Sep 11 08:19:58 eratostene systemd[1]: meilisearch.service: Main process exited, code=exited, status=101/n/a
Sep 11 08:19:58 eratostene systemd[1]: meilisearch.service: Failed with result 'exit-code'.
```
### Additional context

_No response_

### System metadata
```
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/i2ph69njb7121m5z49mjmiy4bqjd6vrl-stdenv-linux
copying path '/nix/store/i2ph69njb7121m5z49mjmiy4bqjd6vrl-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441978
