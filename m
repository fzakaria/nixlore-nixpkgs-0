From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/btrbk: sudo can also be provided by run0
Date: Thu, 27 Aug 2026 11:37:48 +0000
Message-ID: <557025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557025
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The btrbk module requires that either security.doas or security.sudo be enabled, as these commands are hard-coded within btrbk. However, a sudo binary is also provided with `security.run0.enableSudoAlias = true;`.

### Steps to reproduce

```nix
{
  services.btrbk.instances.btrbk = { /* ... */ };
  security.sudo.enable = false;
  security.run0.enableSudoAlias = true;
}
```

The btrbk module's assertion will fail, and the configuration won't build.
Removing the btrbk configuration allows the system to build, where you can observe that `/run/current-system/sw/bin/sudo` exists and points (directly, no suid!) to `${pkgs.run0-sudo-shim}/bin/sudo`.

### Expected behaviour

Btrbk should allow using run0 as a sudo alternative. The shim implements the same options for exactly that reason.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The btrbk nixos module needs either sudo or doas enabled in the configuration

       note: trace involved the following derivations:
       derivation 'nixos-system-stickerbox-26.11.20260823.56c02bc'
       derivation 'etc'
       derivation 'btrbk-btrbk.conf'
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260823.56c02bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, i686-windows, riscv64-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/linus/.config/nix/nix.conf:/nix/store/wcqdas1sflxvpqd3zgs0a0hyma72i52l-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/linus/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/linus/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/linus/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/vnafrww9nnqb9y6p9m1nq5nmbafwm7db-lix-2.95.2/share`
 - nixpkgs: `/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source`

### Notify maintainers

@oxalica 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557025
