From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rclone: fails to build on darwin
Date: Mon, 25 May 2026 22:29:25 +0000
Message-ID: <524220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524220
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`rclone` fails to build from `nixpkgs-unstable` on `aarch64-darwin`

### Steps to reproduce
```
╭ manzana.local  ~  39ms  ✘128
╰🡒  git ls-remote https://github.com/nixos/nixpkgs nixpkgs-unstable
f9d8b65950353691ab56561e7c73d2e1063d810b        refs/heads/nixpkgs-unstable
```
```
╭ manzana.local  ~  0sec  ✘1
╰🡒  nix build github:nixos/nixpkgs/f9d8b65950353691ab56561e7c73d2e1063d810b#rclone -L
rclone> Using versionCheckHook
rclone> Running phase: unpackPhase
rclone> unpacking source archive /nix/store/9090b89k69r9x1054dnshx34pw6b45y5-source
rclone> source root is source
rclone> Running phase: patchPhase
rclone> Running phase: updateAutotoolsGnuConfigScriptsPhase
rclone> Running phase: configurePhase
rclone> Running phase: buildPhase
rclone> Building subPackage ./.
rclone> # github.com/winfsp/cgofuse/fuse
rclone> vendor/github.com/winfsp/cgofuse/fuse/host_cgo.go:119:10: fatal error: 'fuse.h' file not found
rclone>   119 | #include <fuse.h>
rclone>       |          ^~~~~~~~
rclone> 1 error generated.
❌ github:nixos/nixpkgs/f9d8b65950353691ab56561e7c73d2e1063d810b#rclone
error: Cannot build '/nix/store/3qpg6xj7kih7ia756gpl7fcd65wi6wl5-rclone-1.74.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/a97g2icyzpi3q1y1067vy7x0kckfvf71-rclone-1.74.2
         /nix/store/l5rzksk1lh574lsbphmpjknh160gpl98-rclone-1.74.2-man
       Last 14 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/9090b89k69r9x1054dnshx34pw6b45y5-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./.
       > # github.com/winfsp/cgofuse/fuse
       > vendor/github.com/winfsp/cgofuse/fuse/host_cgo.go:119:10: fatal error: 'fuse.h' file not found
       >   119 | #include <fuse.h>
       >       |          ^~~~~~~~
       > 1 error generated.
       For full logs, run:
         nix log /nix/store/3qpg6xj7kih7ia756gpl7fcd65wi6wl5-rclone-1.74.2.drv
```
### Expected behaviour

Not sure, I assume `rclone` didn't drop darwin support.

I haven't seen anything in the most recent release that looks obvious, I'll look at commits to rclone next.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.0) 2.34.6`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524220
