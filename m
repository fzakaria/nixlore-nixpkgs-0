From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixos-init: silently skips configured boot-time scripts
Date: Fri, 26 Dec 2025 21:48:27 +0000
Message-ID: <474445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474445
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Currently, the following options are **silently** ignored when `nixos-init` is enabled:

- `boot.postBootCommands`
- `powerManagement.powerUpCommands`
- `system.activationScripts`

Since these options may be configured by other modules, users may be unaware that some functionality has been disabled. Or, they may be unaware that all of these options conflict with `nixos-init`.

### Steps to reproduce

1. Configure one of the options listed above.
2. Reboot, observing the script executes.
3. Configure `system.nixos-init.enable = true`.
4. Reboot, observing the script no longer executes.

### Expected behaviour

Evaluation error on build, indicating that `nixos-init` is incompatible with options that configure scripts to run at boot.

### Additional context

These options can easily be asserted to be empty when `nixos-init` is enabled:

- `boot.postBootCommands` is configured by a few modules in-tree, but it is empty in most systems.
- `powerManagement.powerUpCommands` is not configured at all in-tree.

But `system.activationScripts` has a lot in it, even when the system is properly configured to use `nixos-init`.

It would be nice to tag each activation script with a flag indicating whether it runs at boot or only during `switch`/`test`, so that `nixos-init` could assert that no activation scripts are required that run at boot. Other features like e.g. `system.etc.overlay` could adjust that flag on the activation scripts.

In this way, instead of asserting that `nixos-init` requires `system.etc.overlay`, we can let that fact emerge from the incompatibility of `nixos-init` with activation scripts.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`

### Notify maintainers

@nikstur 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474445
