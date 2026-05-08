From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: style.interface.helpHidden is incorrectly set
Date: Fri, 08 May 2026 01:47:10 +0000
Message-ID: <517887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517887
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixos-unstable 26.05.20260505.549bd84 (Yarara)

### Describe the bug

When setting `limine.style.interface.helpHidden = true;` in the configuration, the generated limine.conf contains:
```
interface_help_hidden: True
```
However, this setting does not take effect because the correct value should be `yes` instead of `True`.

### Steps to reproduce
```
  limine = {
    enable = true;
    style.interface = {
      branding = " ";
      helpHidden = true;
    };
  };
```
### Expected behaviour

Setting the setting to true should disable the keybind information in the boot loader.

### Screenshots

https://github.com/user-attachments/assets/ea6519e1-cb80-4353-82d2-5e94666c1cff

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/avx6wgw9vk5761b8zc9353pqxan82s4s-source`

### Notify maintainers

@Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/517887
