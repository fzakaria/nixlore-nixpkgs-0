From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shotcut: Crash opening file dialog in Gnome
Date: Tue, 10 Feb 2026 12:02:26 +0000
Message-ID: <489056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489056
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When I perform any action that opens a file picker in Shotcut, it immediately crashes. In the past, the crash only occured when Shotcut was launched from Gnome's launcher: when run from a terminal, it behaved correctly. This appears to have changed in the past few days, and now the application crashes consistently.

### Steps to reproduce

1. Launch Shotcut
2. Try to save the empty project

### Expected behaviour

The file picker opens normally

### Screenshots

_No response_

### Relevant log output

```console
As the issue did not occur when run from a terminal, I tried using `strace` to spy on write syscalls from Shotcut. What I found was not helpful:


write(12, "\1\0\0\0\0\0\0\0", 8)        = 8
write(12, "\1\0\0\0\0\0\0\0", 8)        = 8
write(58, "\1\0\0\0\0\0\0\0", 8)        = 8
write(12, "\1\0\0\0\0\0\0\0", 8)        = 8
write(58, "\1\0\0\0\0\0\0\0", 8)        = 8
write(58, "\1\0\0\0\0\0\0\0", 8)        = 8
write(12, "\1\0\0\0\0\0\0\0", 8)        = 8
write(12, "\1\0\0\0\0\0\0\0", 8)        = 8
write(12, "\1\0\0\0\0\0\0\0", 8)        = 8
write(58, "\1\0\0\0\0\0\0\0", 8)        = 8
--- SIGTRAP {si_signo=SIGTRAP, si_code=SI_KERNEL, si_addr=NULL} ---
+++ killed by SIGTRAP (core dumped) +++
```

The write operations all occurred before I hit the save button. Upon hitting the save button, the `SIGTRAP` line was printed immediately, the program stopped responding shortly after, and the final `killed by SIGTRAP` line was printed when the window closed.

When run in a terminal, I get the following output:

```
(shotcut:51316): GLib-GIO-ERROR **: 23:05:52.298: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

### Additional context

This looks somewhat similar to #487961, but affecting a different package.

* The crash still occurs when it is run in an isolated shell with `nix-shell -p shotcut --command shotcut`
* However, the app does not crash when I use the `--pure` flag. Instead, it uses a QT file picker

I get the same error (with identical `write` syscalls) when I use KdenLive.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 25.11 (Xantusia), 25.11.5198.e576e3c9cf9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/w5j7dql1w9jwylkvl5fji8pphc0rgidl-nixos-25.11/nixos`

For reference, this is my full system configuration: https://github.com/MaddyGuthridge/.dotfiles/tree/main/nixos

### Notify maintainers

@woffs @peti 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489056
