From: "Finchiedev" <Finchiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic: broken text rendering for children of cosmic-session
Date: Thu, 22 Oct 2026 08:18:33 +0000
Message-ID: <577229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577229
X-GitHub-Login: Finchiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When opening apps directly in the COSMIC desktop, e.g. via shortcuts or applets, font rendering is completely broken and only the outlines of glyphs seem to be shown. Those same apps render text perfectly when opened via the launcher or a terminal.

### Steps to reproduce

Broken rendering:
- Log in to the COSMIC desktop
- Open the power applet
- Click "settings"
- Text appears as solid rectangles

Correct rendering:
- Log in to the COSMIC desktop
- Open the launcher via shortcut
- Type "cosmic-settings" and press enter
- Text renders correctly

### Expected behaviour

Text renders correctly :)

### Screenshots

Broken rendering
https://github.com/user-attachments/assets/a4a59184-3ed4-4971-8209-83d78c64f902

Correct rendering
https://github.com/user-attachments/assets/c78d2ad5-0b24-4493-9c5b-e126d50391c0

### Relevant log output
```console

```
### Additional context

I'm using a laptop with both an integrated and dedicated GPU, and it seems like this is due to cosmic-session not setting `VK_LOADER_DRIVERS_SELECT=*intel*` for direct child processes. Running a libcosmic app from my terminal, text rendering works perfectly, and unsetting that environment variable reproduces the rendering error.

I assume this is due to some interaction with the GPU driver, and that there's some logic in `libcosmicAppHook` missing from `cosmic-session` or similar. I wasn't able to find the root cause of the issue, but very happy to help in whatever way I can :)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10-zen1, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.97.0-dev-pre20261021-dev_27c8a88
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/finchie/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/finchie/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/finchie/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/finchie/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/pg2kkhrx15v5gzkpgkmpz1amcj9ysy3l-lix-2.97.0-dev-pre20261021-dev_27c8a88/share`
 - channels(root): `"nixos"`
 - channels(finchie): `""`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source

### Notify maintainers

@NixOS/cosmic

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577229
