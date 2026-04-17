From: "scgtrp" <scgtrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: can't disable graphical mode + misleading default wallpaper
Date: Fri, 17 Apr 2026 06:44:18 +0000
Message-ID: <510794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510794
X-GitHub-Login: scgtrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The `install-limine.py` script [hardcodes `graphics: yes` in the config file it generates](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/system/boot/loader/limine/limine-install.py#L463), even if I attempt to turn it off with `extraConfig = "graphics: no"` (which just generates a config file containing both `graphics: no` and `graphics: yes`).

Additionally, the default `wallpapers` is [supposedly an empty array](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/system/boot/loader/limine/limine.nix#L222), and that's what search.nixos.org claims is the default for that setting, but it [actually defaults to an image if you don't set it](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/system/boot/loader/limine/limine.nix#L374). Explicitly setting it to `[]` does the right thing.

### Steps to reproduce

(see above)

### Expected behaviour

I should be able to set `graphics: no`, and the default wallpaper should... uh, match the default wallpaper.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.9320.1766437c5509`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/bgsxhkpmjfhzlypp85c6rx8n04zcbd8y-nixpkgs/nixpkgs`

### Notify maintainers

@JohnRTitor @lzcunt @Prince213 @programmerlexi @ryand56 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/510794
