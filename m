From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ZFS: ZFS-2.4.1 + kernel-6.19
Date: Thu, 16 Apr 2026 05:05:36 +0000
Message-ID: <510485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510485
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

zfs-2.4.1+kernel-6.19 not available in 25.11

### Steps to reproduce

sudo nixos-rebuild switch --upgrade

### Expected behaviour

kernel-6.19+zfs-2.4.1 installed

### Screenshots

_No response_

### Relevant log output
```console
evaluating file '/nix/store/2vz0cwchpn66gxx543j8kk0k40ipgfyd-nixos-25.11/nixos/pkgs/os-specific/linux/kmod/aggregator.nix'
error:
… while calling the 'derivationStrict' builtin
at <nix/derivation-internal.nix>:37:12:
36|
37|   strict = derivationStrict drvAttrs;
|            ^
38|

… while evaluating derivation 'nixos-system-kirill-25.11.9214.7e495b747b51'
whose name attribute is located at /nix/store/2vz0cwchpn66gxx543j8kk0k40ipgfyd-nixos-25.11/nixos/pkgs/stdenv/generic/make-derivation.nix:541:13

… while evaluating attribute 'buildCommand' of derivation 'nixos-system-kirill-25.11.9214.7e495b747b51'
at /nix/store/2vz0cwchpn66gxx543j8kk0k40ipgfyd-nixos-25.11/nixos/nixos/modules/system/activation/top-level.nix:69:7:
68|       passAsFile = [ "extraDependencies" ];
69|       buildCommand = systemBuilder;
|       ^
70|

… while evaluating the option `system.systemBuilderCommands':

… while evaluating definitions from `/nix/store/2vz0cwchpn66gxx543j8kk0k40ipgfyd-nixos-25.11/nixos/nixos/modules/system/boot/kernel.nix':

(stack trace truncated; use '--show-trace' to show the full, detailed trace)

error: Package ‘zfs-kernel-2.4.0-6.19.12’ in /nix/store/2vz0cwchpn66gxx543j8kk0k40ipgfyd-nixos-25.11/nixos/pkgs/os-specific/linux/zfs/generic.nix:331 is marked as broken, refusing to evaluate.

a) To temporarily allow broken packages, you can use an environment variable
for a single invocation of the nix tools.

$ export NIXPKGS_ALLOW_BROKEN=1

Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
then pass `--impure` in order to allow use of environment variables.

b) For `nixos-rebuild` you can set
{ nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
{ allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.21, NixOS, 25.11 (Xantusia), 25.11.9214.7e495b747b51`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.4`
- channels(root): `"nixos-25.11"`
- nixpkgs: `/nix/store/2vz0cwchpn66gxx543j8kk0k40ipgfyd-nixos-25.11/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/510485
