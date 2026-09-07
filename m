From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cloudflare-warp: "Could not update firewall rules"
Date: Mon, 07 Sep 2026 10:37:44 +0000
Message-ID: <560833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560833
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Hi,

I run `cloudflare-warp` service like so:
```nix
  services.cloudflare-warp.enable = true;
  services.cloudflare-warp.package = pkgsUnstable.cloudflare-warp; # 2026.7.1343.0

  # The following was suggested during several iterations by an AI, nothing helped.
  services.cloudflare-warp.openFirewall = true;
  networking.firewall.trustedInterfaces = [ "lo" ];
  networking.firewall.enable = true;
  systemd.services.cloudflare-warp.path = with pkgs; [
    iptables
    nftables
    iproute2
    kmod
    bash
  ];
```
where `pkgs` and `pkgsUntable` are:
```nix
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/a3116115851d68b8952a2a4221cc25a84e56b532"; # nixos-26.05 2026-09-02
    nixos-unstable.url = "github:NixOS/nixpkgs/3ed67ec0a4d3c7ab4ae1f04f8ee8df07bfa506a2"; # nixos-unstable 2026-09-02
...
```I recently updated my system to these commits and can't connect to my organizations VPN anymore. I am registred
```
> warp-cli registration show
Account type: Team
ID: 0...
Device ID: 01a...
Public key: 31d8....
Account ID: 154....
Organization: <MY_ORG>
```
Running `warp-cli connect` doesn't help:
```
> warp-cli status
Status update: Disconnected
Reason: Manual Disconnection
> warp-cli connect
Success
> warp-cli status
Status update: Disconnected
Reason: Manual Disconnection
```
The "Split Tunnel" window in the GUI shows that some IPs are should be routed via Cloudflare but they aren't.

`nft` does not produce anything related to Cloudflare
```
> sudo nft list tables
table ip filter
table ip6 filter
table ip mangle
table ip6 mangle
table ip nat
table ip6 nat
table ip raw
```
It suspiciously looks like `nft` is not available fore `warp-svc` although this problem had occurred and been fixed in the past.

### Steps to reproduce

See above.

### Expected behaviour

Icon shows white cloud, machines-behind-VPN can be accessed

### Screenshots

_No response_

### Relevant log output
```console
sept. 07 12:11:38 nixos warp-svc[342915]: 2026-09-07T10:11:38.236Z  WARN main_loop: warp::warp_service::actor_compat: Failed to handle warp compat command err=Could not update firewall rules
sept. 07 12:11:38 nixos warp-svc[342915]: Caused by:
sept. 07 12:11:38 nixos warp-svc[342915]:     An error occurred while trying to apply firewall rules: No such file or directory (os error 2)
sept. 07 12:11:38 nixos warp-svc[342915]: Stack backtrace:
sept. 07 12:11:38 nixos warp-svc[342915]:    0: <anyhow::Error as core::convert::From<warp::warp_service::Error>>::from
sept. 07 12:11:38 nixos warp-svc[342915]:    1: <tracing::instrument::Instrumented<<warp::warp_service::WarpService>::handle_command::{closure#0}::{closure#0}::{closure#0}> as core::future::future::Future>::poll
sept. 07 12:11:38 nixos warp-svc[342915]:    2: <std::thread::local::LocalKey<core::cell::Cell<core::option::Option<core::ptr::non_null::NonNull<async_backtrace::frame::Frame>>>>>::with::<<async_backtrace::frame::Frame>::in_scope<<async_backtrace::framed::Framed<<warp::warp_service::WarpService>::handle_command::{closure#0}::{closure#0}> as core::future::future::Future>::poll::{closure#0}, core::task::poll::Poll<core::result::Result<(), anyhow::Error>>>::{closure#0}, core::task::poll::Poll<core::result::Result<(), anyhow::Error>>>
sept. 07 12:11:38 nixos warp-svc[342915]:    3: <std::thread::local::LocalKey<core::cell::Cell<core::option::Option<core::ptr::non_null::NonNull<async_backtrace::frame::Frame>>>>>::with::<<async_backtrace::frame::Frame>::in_scope<<async_backtrace::framed::Framed<<warp::warp_service::WarpService>::handle_main_loop_compat_command::{closure#0}::{closure#0}> as core::future::future::Future>::poll::{closure#0}, core::task::poll::Poll<()>>::{closure#0}, core::task::poll::Poll<()>>
sept. 07 12:11:38 nixos warp-svc[342915]:    4: <warp::warp_service::WarpService>::main_loop::<<firewall::engine::FirewallEngine>::engine<firewall::linux::Firewall>::{closure#0}>::{closure#0}::{closure#0}::{closure#0}
sept. 07 12:11:38 nixos warp-svc[342915]:    5: <std::thread::local::LocalKey<core::cell::Cell<core::option::Option<core::ptr::non_null::NonNull<async_backtrace::frame::Frame>>>>>::with::<<async_backtrace::frame::Frame>::in_scope<<async_backtrace::framed::Framed<<warp::warp_service::WarpService>::main_loop<<firewall::engine::FirewallEngine>::engine<firewall::linux::Firewall>::{closure#0}>::{closure#0}::{closure#0}> as core::future::future::Future>::poll::{closure#0}, core::task::poll::Poll<core::result::Result<(), warp::warp_service::Error>>>::{closure#0}, core::task::poll::Poll<core::result::Result<(), warp::warp_service::Error>>>
sept. 07 12:11:38 nixos warp-svc[342915]:    6: <core::future::poll_fn::PollFn<<warp::warp_service::WarpService>::start::{closure#0}::{closure#0}::{closure#9}> as core::future::future::Future>::poll
sept. 07 12:11:38 nixos warp-svc[342915]:    7: <warp::warp_service::WarpService>::start::{closure#0}::{closure#0}
sept. 07 12:11:38 nixos warp-svc[342915]:    8: <std::thread::local::LocalKey<core::cell::Cell<core::option::Option<core::ptr::non_null::NonNull<async_backtrace::frame::Frame>>>>>::with::<<async_backtrace::frame::Frame>::in_scope<<async_backtrace::framed::Framed<<warp::warp_service::WarpService>::start::{closure#0}::{closure#0}> as core::future::future::Future>::poll::{closure#0}, core::task::poll::Poll<core::result::Result<(), warp::warp_service::Error>>>::{closure#0}, core::task::poll::Poll<core::result::Result<(), warp::warp_service::Error>>>
sept. 07 12:11:38 nixos warp-svc[342915]:    9: <std::thread::local::LocalKey<tokio::task::local::LocalData>>::with::<<tokio::task::local::LocalSet>::with<core::task::poll::Poll<core::result::Result<(), warp::warp_service::Error>>, <tokio::task::local::RunUntil<warp_svc::run_warp::{closure#0}> as core::future::future::Future>::poll::{closure#0}>::{closure#0}, core::task::poll::Poll<core::result::Result<(), warp::warp_service::Error>>>
sept. 07 12:11:38 nixos warp-svc[342915]:   10: warp_svc::main::{closure#0}
sept. 07 12:11:38 nixos warp-svc[342915]:   11: <tokio::runtime::park::CachedParkThread>::block_on::<core::pin::Pin<alloc::boxed::Box<warp_svc::main::{closure#0}>>>
sept. 07 12:11:38 nixos warp-svc[342915]:   12: tokio::runtime::context::runtime::enter_runtime::<<tokio::runtime::scheduler::multi_thread::MultiThread>::block_on<core::pin::Pin<alloc::boxed::Box<warp_svc::main::{closure#0}>>>::{closure#0}, core::result::Result<(), warp::warp_service::Error>>
sept. 07 12:11:38 nixos warp-svc[342915]:   13: <tokio::runtime::runtime::Runtime>::block_on::<warp_svc::main::{closure#0}>
sept. 07 12:11:38 nixos warp-svc[342915]:   14: warp_svc::main
sept. 07 12:11:38 nixos warp-svc[342915]:   15: std::sys::backtrace::__rust_begin_short_backtrace::<fn() -> core::result::Result<(), warp::warp_service::Error>, core::result::Result<(), warp::warp_service::Error>>
sept. 07 12:11:38 nixos warp-svc[342915]:   16: std::rt::lang_start::<core::result::Result<(), warp::warp_service::Error>>::{closure#0}
sept. 07 12:11:38 nixos warp-svc[342915]:   17: std::rt::lang_start_internal
sept. 07 12:11:38 nixos warp-svc[342915]:   18: main
sept. 07 12:11:38 nixos warp-svc[342915]:   19: __libc_start_call_main
sept. 07 12:11:38 nixos warp-svc[342915]:   20: __libc_start_main_alias_2
sept. 07 12:11:38 nixos warp-svc[342915]:   21: _start name="Command(Connect)"
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.48, NixOS, 26.05 (Yarara), 26.05.20260901.a311611`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/kd6sgqmk9f1fymkal5j1fyjcay4gs3jb-source`

### Notify maintainers

@WolfangAukang
@treyfortmuller
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560833
