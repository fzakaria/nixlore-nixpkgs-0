From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patool: shell completions do not work
Date: Sat, 04 Oct 2025 01:12:25 +0000
Message-ID: <448393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448393
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Installing patool correctly links the shell completions files to the current system, but they do not work in ZSH (and possibly other shells).

At first, I suspected it was because the `#compdef` line had a `/nix/store` path and not just the binary name (and I use `symlinkJoin` to wrap the package, which would've resulted in a different store path), but changing that did not fix the completions for me.

That entire shell completions file just looks totally wrong to me, but I'm don't actually know a whole lot about writing shell completions, so I don't know if my assessment is correct.

### Steps to reproduce

1. Add `pkgs.patool` to the system closure to `users.users.<name>.packages` (or global, I didn't test)
2. Use Zsh and enable completions
3. Rebuild and try to use the completions

### Expected behaviour

Pressing `patool <tab>` should show subcommands like "extract", "create", etc.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Shell completions were previously added in https://github.com/NixOS/nixpkgs/issues/334457.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/frontear/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/frontear/.nix-profile/etc/xdg/nix/nix.conf:/home/frontear/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/frontear/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/frontear/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/h3kk1353iq1msxr8s3lha1iac7icsqy2-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/23a2fc0ha64j2ygaq8b9gaqc5sb0whf7-lix-2.93.3/share`
 - nixpkgs: `/nix/store/x1481kybd167siwn0vcslf8wma78jlza-input-farm/nixpkgs`

### Notify maintainers

@marius851000 as the maintainer
@PRESFIL as the author of https://github.com/NixOS/nixpkgs/issues/334457

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448393
