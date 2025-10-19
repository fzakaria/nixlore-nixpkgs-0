From: "rainx0r" <rainx0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: style.interface.helpHidden is incorrectly set
Date: Sun, 19 Oct 2025 18:05:24 +0000
Message-ID: <453576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453576
X-GitHub-Login: rainx0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Currently setting `boot.loader.limine.style.interface.helpHidden` to `true` or `false` results in the pythonic boolean value `True` or `False` being written into `/boot/limine/limine.conf` for `interface_help_hidden`. However, limine uses `yes` and `no` in its config files, so it doesn't understand the value for this option and the option fails to do anything.

In other words, right now, setting `boot.loader.limine.style.interface = true` does not result in the help being hidden, because this writes `interface_help_hidden: True` in the `.conf` file.

### Steps to reproduce

Set `boot.loader.limine.enable = true;` and `boot.loader.limine.style.interface.helpHidden = true;` and observe that 1) `/boot/limine/limine.conf` has `interface_help_hidden: True` when it should be `interface_help_hidden: yes` 2) the help text still appears on reboot

### Expected behaviour

Setting the setting to true should disable the keybind information in the boot loader.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm pretty sure this issue comes from the setting being written with `option_from_config` in [limine-install.py](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/loader/limine/limine-install.py#L467) rather than added later with [custom yes/no mapping like `editorEnabled`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/loader/limine/limine-install.py#L442) so this would hopefully be an easy fix?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2, NixOS, 25.11 (Xantusia), 25.11.20251014.2ea1239`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/mhccgdrs0l42c8dhvcnxffs6myp6zcyx-source`

### Notify maintainers

@JohnRTitor @lzcunt @phip1611 @Prince213 @programmerlexi @surfaceflinger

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
GitHub: https://github.com/NixOS/nixpkgs/issues/453576
