From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: systemd-localed ignores services.xserver.xkb.layout
Date: Sat, 11 Jul 2026 11:08:51 +0000
Message-ID: <540709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540709
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

systemd-localed used to pick up `config.services.xserver.xkb.layout`, but this broke in version `26.11pre1031299.0bb7ec54c848`.

### Steps to reproduce

1. Set `config.services.xserver.xkb.layout="jp"`
2. Reboot
3. Check `localectl`

### Expected behaviour

The output of `localectl` should show `X11 Layout: jp` instead of `X11 Layout: (unset)`

### Screenshots

_No response_

### Relevant log output
```console
$ nix repl
Nix 2.34.8
Type :? for help.
nix-repl> :l <nixpkgs/nixos>
Added 6 variables.
config, options, pkgs, system, vm, vmWithBootLoader

nix-repl> config.console.keyMap
"jp106"

nix-repl> config.services.xserver.xkb.layout
"jp"

In NixOS 26.11pre1031299.0bb7ec54c848:

$ localectl
System Locale: LANG=en_US.UTF-8
    VC Keymap: (unset)
   X11 Layout: (unset)
   
In NixOS 26.11pre1027867.d407951447dc:

$ localectl
System Locale: LANG=en_US.UTF-8
    VC Keymap: (unset)
   X11 Layout: jp
    X11 Model: pc104
  X11 Options: terminate:ctrl_alt_bksp
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11pre1027867.d407951447dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lm3divzy67b3vgv2s3xrdcskhddkjxc6-nixos/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540709
