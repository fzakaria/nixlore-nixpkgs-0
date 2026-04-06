From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kdenlive: built-in ML Speech-To-Text and Object detection plugins currently broken
Date: Mon, 06 Apr 2026 17:38:45 +0000
Message-ID: <507330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507330
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

built-in ML-based plugins (Speech-To-Text and Object detection under Settings -> Plugins) fail to run after downloading models with "libstdc++.so.6: cannot open shared object file", presumably due to use of dynamically-linked executables in those plugins by default.

### Steps to reproduce

1. Open Kdenlive from nixpkgs
2. Go to Settings -> Plugins
3. Click "Install" under either Speech-to-text/Object detection
4. After collecting models and `pip` packages, it fails to initialize the afformentioned built-in plugins

### Expected behaviour

Plugins should work after installation.

### Screenshots

_No response_

### Relevant log output
```console
Error while running python3 script:
 /nix/store/78yj05gmm211frcqzdlz3ky69r47q0lp-kdenlive-25.12.3/share/kdenlive/scripts/checkgpu.py
Traceback (most recent call last):
  File "/nix/store/78yj05gmm211frcqzdlz3ky69r47q0lp-kdenlive-25.12.3/share/kdenlive/scripts/checkgpu.py", line 5, in <module>
    import torch
  File "/home/user/.local/share/kdenlive/venv-sam/lib/python3.13/site-packages/torch/__init__.py", line 442, in <module>
    from torch._C import *  # noqa: F403
    ^^^^^^^^^^^^^^^^^^^^^^
ImportError: libstdc++.so.6: cannot open shared object file: No such file or directory
```
### Additional context

There are two potential solutions as I see it rn:
- Additional wrapping or FHS env to make built-in installation process "just work"
- Provide additional options to the Nix Package so that "Use system packages only" would work? And then force it on and disable ability to install using built-in pip dependency installer entirely.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/gs1xp2l02p9mvgrmrxvxg60c87bxwirx-plasma-workspace-6.6.3/etc/xdg/nix/nix.conf:/nix/store/jiwq3wv6blg0m3djh0q3zm1r9pwwls1j-kglobalacceld-6.6.3/etc/xdg/nix/nix.conf:/nix/store/ljkzqlp40ga335xafy1h3wr4s07ykn91-baloo-6.24.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mh58z81w3jic0pla0j4yh5sq7ydc2kvy-lix-2.94.0/share`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507330
