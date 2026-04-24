From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lix: Please allow overriding log-dir
Date: Fri, 24 Apr 2026 00:07:31 +0000
Message-ID: <512948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512948
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The lix package supports overriding `store-dir`, `state-dir`, and `sysconfdir` (via `storeDir`, `stateDir`, and `confDir`), but not `log-dir`. The default is `/nix/var/log/nix`, which often isn't suitable in cases where the other three would be overridden. Please provide a `logDir` attribute to override the `log-dir` meson object.

### Steps to reproduce
```bash
$ nix-build --expr "
(import <nixpkgs> {}).lix.override {
  storeDir = \"$HOME/.local/share/nix\";
  stateDir = \"$HOME/.local/state/nix\";
  logDir = \"$HOME/.local/state/nix/log\";
  confDir = \"$HOME/.config/nix\";
}"
```
### Expected behaviour

Builds with `log-dir` set to `~/.local/state/nix/log`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/erik.a.jensen/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ylbrql19ngr2wypjiviyx21qvbwpd79z-lix-2.95.1/share`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/erik.a.jensen/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@lf- @Qyriad @RaitoBezarius

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512948
