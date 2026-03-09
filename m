From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/power-management: systemd-analyze fails on empty boot/shutdown commands
Date: Mon, 09 Mar 2026 18:57:57 +0000
Message-ID: <498310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498310
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

#447426 changed the script for e.g. *powerDownCommands* to a single assignment in the unit.
This causes issues when there are no such commands since the unit is generated without *Exec* statements as [shown in my Hydra build after the latest *nixos-unstable* bump](https://hydra.cloud.bsocat.net/eval/846486).

Unit without exec statements
```ini
[Unit]
Before=shutdown.target
DefaultDependencies=false
Description=Pre-Shutdown Actions

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/vnc4174wvr9mjncdj95k7kbgwxxzphwp-glibc-locales-2.42-51/lib/locale/locale-archive"
Environment="PATH=/nix/store/hlxw2q9qansq7bn52xvlb5badw3z1v8s-coreutils-9.10/bin:/nix/store/b3rx5wac9hhfxn9120xkcvdwj51mc9z2-findutils-4.10.0/bin:/nix/store/8laf6k81j9ckylrigj3xsk76j69knhvl-gnugrep-3.12/bin:/nix/store/wv7qq5yb8plyhxji9x3r5gpkyfm2kf29-gnused-4.9/bin:/nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-259/bin:/nix/store/hlxw2q9qansq7bn52xvlb5badw3z1v8s-coreutils-9.10/sbin:/nix/store/b3rx5wac9hhfxn9120xkcvdwj51mc9z2-findutils-4.10.0/sbin:/nix/store/8laf6k81j9ckylrigj3xsk76j69knhvl-gnugrep-3.12/sbin:/nix/store/wv7qq5yb8plyhxji9x3r5gpkyfm2kf29-gnused-4.9/sbin:/nix/store/wxyn8d3m8g4fnn6xazinjwhzhzdg6wib-systemd-259/sbin"
Environment="TZDIR=/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/share/zoneinfo"
Type=oneshot

[Install]
WantedBy=shutdown.target
```
This is an [invalid configuration as confirmed by *systemd-analyze*](https://hydra.cloud.bsocat.net/build/951405/nixlog/67) (see also #360426).

### Steps to reproduce

- #360426 can be used [as the basis for a nixpkgs patch](https://git.shell.bsocat.net/infra/tree/nixpkgs/patch/nixos-systemd-0001-optional-build-time-systemd-verify.patch?h=5d03a0d0e3902c8eba2172a8002477d57c0a0193) which will verify this at build time
- running *systemd-analyze* on a built system should exhibit this too

### Expected behaviour

all units should be valid

### Screenshots

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/5w46fznccq5lx03crlbk5a6x0vwkgp97-system-units.drv
system-units> building '/nix/store/5w46fznccq5lx03crlbk5a6x0vwkgp97-system-units.drv'
system-units> pre-shutdown.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
system-units> pre-sleep.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
system-units>
system-units> Failed to verify systemd configuration.
system-units> You can disable this check using `systemd.verifyDefaultTarget`.
```
### Additional context

It is most likely enough to check for empty variables and insert something a la `true` as the exec, however there is also most definitely a better solution than that kind of hack.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-092064d
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/14ms1asllf901r7m1dppjpj0rw9mih1m-lix-2.95.0-092064d/share`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`

### Notify maintainers

People from #447426:

- @kajusnau
- @SuperSandro2000
- @Stebalien
- @brianmcgillion

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498310
