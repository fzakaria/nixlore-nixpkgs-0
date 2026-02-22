From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/qemu-vm: Disabling authentication for console login via systemd credentials doesn't work
Date: Sun, 22 Feb 2026 16:45:55 +0000
Message-ID: <493079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493079
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Passing `virtualisation.vmVariant.virtualisation.credentials."tty.serial.ttyS0.login.noauth".text = "yes"` should cause the ttyS0 console to not ask for a password.  This does not work.

### Steps to reproduce

Include the following Nix expression in a file, say `minimal-configuration.nix`:
```nix
{
  boot.initrd.systemd.enable = true;
  virtualisation = {
    vmVariant.virtualisation = {
      credentials."tty.serial.ttyS0.login.noauth".text = "yes";
      graphics = false;
      restrictNetwork = true;
    };
  };
}
```
Then run:
```
nix-build '<nixpkgs/nixos>' -A vm -I nixos-config=./minimal-configuration.nix --out-link bad && ./bad/bin/run-nixos-vm
```
and type `root` when prompted for a username.  You will get a password prompt.

### Expected behaviour

No password prompt due to `virtualisation.vmVariant.virtualisation.credentials."tty.serial.ttyS0.login.noauth".text = "yes"`.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

This is a stripped-down version of a larger config that includes an SSH server.  Logging in via SSH reveals that the credential is set correctly.

### System metadata

     - system: `"x86_64-linux"`
     - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05pre946960.d1c15b7d5806`
     - multi-user?: `yes`
     - sandbox: `yes`
     - version: `nix-env (Lix, like Nix) 2.94.0
    System type: x86_64-linux
    Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
    Features: gc, signed-caches
    System configuration file: /etc/nix/nix.conf
    User configuration files: /home/demi/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/demi/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/demi/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/demi/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
    Store directory: /nix/store
    State directory: /nix/var/nix
    Data directory: /nix/store/azm88nn29hmfnrrmh1rv0wp32a7kvwmd-lix-2.94.0/share`
     - channels(root): `"nixos, nixpkgs"`
     - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

None I think?  The `meta.maintainers` field for the virtualization modules seems empty.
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
GitHub: https://github.com/NixOS/nixpkgs/issues/493079
