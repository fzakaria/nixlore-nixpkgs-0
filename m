From: "Ninoceros" <Ninoceros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lockbook-desktop: crashes due to a linking error
Date: Tue, 15 Sep 2026 19:28:31 +0000
Message-ID: <563669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563669
X-GitHub-Login: Ninoceros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Lockbook-desktop crashes on startup with:
thread 'main' panicked at /build/lockbook-desktop-26.6.1-vendor/source-registry-0/xkbcommon-dl-0.4.2/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.

The system is running NixOS 26.05 on GNOME/Wayland.


### Steps to reproduce

Install and launch lockbook-desktop from nixpkgs ; It crashes immediately with the error above.

### Expected behaviour

lockbook-desktop should start normally without requiring the user to manually provide additional runtime libraries.

By the way, not sure if it could lead to any further issues, but the versionning of the "lockbook" and "lockbook-desktop" packages aren't the same, 26.6.1 vs 26.9.3 respectively.
An other remark is that it seems to be running in "debug" mode, or is it that the developers left debug messages even in the release version ? In any case, the proof is in the log section.

### Screenshots

_No response_

### Relevant log output

```console
Bug output :
thread 'main' (2854) panicked at /build/lockbook-desktop-26.6.1-vendor/source-registry-0/xkbcommon-dl-0.4.2/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


Debug mode ? :
2026-09-15T19:07:18.187777Z DEBUG sync:request{route="/get-updates-v2"}: lb_rs::io::network: close time.busy=533µs time.idle=244ms
2026-09-15T19:07:18.188691Z DEBUG get_pending_shares: lb_rs::service::share: new
2026-09-15T19:07:18.188732Z DEBUG get_pending_shares: lb_rs::service::share: close time.busy=5.67µs time.idle=63.7µs
2026-09-15T19:07:18.189194Z DEBUG sync: lb_rs::subscribers::syncer: close time.busy=2.98ms time.idle=558ms
2026-09-15T19:07:20.680391Z DEBUG get_usage: lb_rs::service::usage: new
2026-09-15T19:07:20.680456Z DEBUG get_usage:request{route="/get-usage"}: lb_rs::io::network: new
2026-09-15T19:07:21.013863Z DEBUG get_usage:request{route="/get-usage"}: lb_rs::io::network: close time.busy=1.33ms time.idle=332ms
2026-09-15T19:07:21.013914Z DEBUG get_usage: lb_rs::service::usage: close time.busy=1.57ms time.idle=332ms
2026-09-15T19:07:21.190384Z DEBUG sync: lb_rs::subscribers::syncer: new
2026-09-15T19:07:21.190509Z DEBUG sync:request{route="/get-file-ids"}: lb_rs::io::network: new
2026-09-15T19:07:21.505808Z DEBUG sync:request{route="/get-file-ids"}: lb_rs::io::network: close time.busy=1.01ms time.idle=314ms
2026-09-15T19:07:21.505874Z DEBUG sync:request{route="/get-updates-v2"}: lb_rs::io::network: new
2026-09-15T19:07:21.997106Z DEBUG sync:request{route="/get-updates-v2"}: lb_rs::io::network: close time.busy=1.00ms time.idle=490ms
2026-09-15T19:07:21.998686Z DEBUG get_pending_shares: lb_rs::service::share: new
2026-09-15T19:07:21.998731Z DEBUG get_pending_shares: lb_rs::service::share: close time.busy=5.64µs time.idle=70.5µs
2026-09-15T19:07:22.001248Z DEBUG sync: lb_rs::subscribers::syncer: close time.busy=5.94ms time.idle=805ms
2026-09-15T19:08:21.015043Z DEBUG get_usage: lb_rs::service::usage: new
2026-09-15T19:08:21.015104Z DEBUG get_usage:request{route="/get-usage"}: lb_rs::io::network: new
2026-09-15T19:08:21.226689Z DEBUG get_usage:request{route="/get-usage"}: lb_rs::io::network: close time.busy=498µs time.idle=211ms
2026-09-15T19:08:21.226748Z DEBUG get_usage: lb_rs::service::usage: close time.busy=678µs time.idle=211ms
```

### Additional context

Using this package override seems to have solved it for me :

      pkgs.lockbook-desktop.overrideAttrs (old: {
        buildInputs = old.buildInputs ++ [
          pkgs.libxkbcommon
        ];
        runtimeDependencies = (old.runtimeDependencies or []) ++ [
          pkgs.libxkbcommon
        ];
      })

Looking into the source code, "libxkbcommon" seems to already be present in the runtim
eDependencies but not into the buildInputs. So I would recommend to solve this by adding "libxkbcommon" to the buildInputs.

A related pull-request / "fix" would be the following : https://github.com/NixOS/nixpkgs/pull/539096
As we see, "libxkbcommon" seems to have been both added to the runtimeDependencies here, but also deleted from the buildInputs...

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.1947.a0374025a863`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05"`
 - nixpkgs: `/nix/store/rdqvmws9k0ia6h2v27csqmcs0pb3alrj-nixos-26.05/nixos`

### Notify maintainers

@Parth 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563669
