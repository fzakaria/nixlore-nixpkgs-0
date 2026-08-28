From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/polkit: `pkexec` refuses authentication for AD/LDAP users logged in via SSH (but logged in via TTY works!)
Date: Fri, 28 Aug 2026 09:49:50 +0000
Message-ID: <557335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557335
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When I locally run `pkexec` in a GUI Desktop Environment, everything works as intended: I'm presented with a list of admin accounts, I can pick one, enter that accounts password, and everything proceeds.

When I run `pkexec` from a TTY, the same applies: I get the terminal based dialog asking me to pick an admin account, then I have to enter the account's password, and `pkexec` happily runs my executable of choice as super user.

However, when I ssh into a machine (`ssh localhost`) suffices, then I get the terminal dialog asking me for a superuser, and as soon as I pick one, the whole thing errors out:
```
==== AUTHENTICATING FOR org.freedesktop.policykit.exec ====
Authentication is needed to run `/run/current-system/sw/bin/htop' as the super user
Multiple identities can be used for authentication:
< various clear text names from administrator accounts >
 9.  wucke13
Choose identity to authenticate as (1-9): 9
==== AUTHENTICATION FAILED ====
Error executing command as another user: Not authorized

This incident has been reported.
```
I'm not even asked for my password. In the journal for the `polkit` service, there is also not much more detail (despite `security.pokit.debug = true`):
```
systemd[1]: Started Authorization Manager.
polkitd[1682669]: Operator of unix-process:1653887:8647284 FAILED to authenticate to gain authorization for action org.freedesktop.policykit.exec for unix-process:1653887:8647284 [-zsh] (owned by unix-user:my_domain_user)
polkitd[1682669]: 11:23:18.550: Operator of unix-process:1653887:8647284 FAILED to authenticate to gain authorization for action org.freedesktop.policykit.exec for unix-process:1653887:8647284 [-zsh] (owned by unix-user:my_domain_user)
```
Notably, my user is backed by an AD integrated via SSSD. I can not reproduce this with purely local user.
This did work fine back in 25.11.

### Steps to reproduce

- Be on an SSSD provided AD/LDAP user account, locally logged in (i.e. via TTY)
- Run `pkexec top`, choose and administrative account (it does not matter if the admin account is local or from the AD), and authenticate
- Observe `top` starting
- Now login to the same AD/LDAP account via `ssh localhost`
- Run `pkexec top`, choose and administrative account and observe that you are "Not authorized" even before you are asked for a password

### Expected behaviour

`pkexec` behaves the same, no matter whether I'm logged in via a TTY or via ssh.

### Screenshots

_No response_

### Relevant log output
```console
From the polkit journal


systemd[1]: Started Authorization Manager.
polkitd[1682669]: Operator of unix-process:1653887:8647284 FAILED to authenticate to gain authorization for action org.freedesktop.policykit.exec for unix-process:1653887:8647284 [-zsh] (owned by unix-user:my_domain_user)
polkitd[1682669]: 11:23:18.550: Operator of unix-process:1653887:8647284 FAILED to authenticate to gain authorization for action org.freedesktop.policykit.exec for unix-process:1653887:8647284 [-zsh] (owned by unix-user:my_domain_user)
```
### Additional context

I'm not sure if `security.polkit.debug = lib.mkForce true` actually does a thing?

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.1.177, NixOS, 26.05 (Yarara), 26.05.20260707.0ad6f47`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, aarch64_be-linux, alpha-linux, armv6l-linux, armv7l-linux, i686-linux, i686-windows, loongarch64-linux, mips-linux, mips64-linux, mips64-linuxabin32, mips64el-linux, mips64el-linuxabin32, mipsel-linux, powerpc-linux, powerpc64-linux, powerpc64le-linux, riscv32-linux, riscv64-linux, sparc-linux, sparc64-linux, wasm32-wasi, wasm64-wasi, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/root/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lpvisrx9j2l4rrd6wd8p5152kr9f41rn-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557335
