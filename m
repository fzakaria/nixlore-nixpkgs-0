From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.systemsettings: Generates fontconfig file that breaks emojis in Firefox
Date: Sat, 28 Mar 2026 22:55:02 +0000
Message-ID: <504527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504527
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When opening `KDE System Settings -> Text & Fonts`, KDE generates a user fontconfig file at `~/.config/fontconfig/font.conf`. This configuration somehow breaks rendering of Noto Color Emoji on Firefox.

### Steps to reproduce

0. Delete `~/.config/fontconfig/fonts.conf` if it exists.
1. Launch Firefox & go to a page containing emojis to observe they get rendered
2. Open KDE System Settings & navigate to the Text & Fonts page. Observe as `~/.config/fontconfig/fonts.conf` gets generated
3. Quit & restart Firefox
4. Go to a page containing emojis to observe they no longer get rendered

### Expected behaviour

Emojis should successfully render.

### Screenshots

Without the KDE generated `~/.config/fontconfig/font.conf`:

https://github.com/user-attachments/assets/8b23661c-83e7-4c76-b8cb-e2e685ce6999

With the KDE generated `~/.config/fontconfig/font.conf`:

https://github.com/user-attachments/assets/7a1a649d-3199-4b14-9964-cf501adff26b

### Relevant log output
```console
N/A
```
### Additional context

This issue is reproducible on NixOS' graphical ISO image.

I am currently aware of 3 workarounds:

- Delete the user `font.conf` & refrain from viewing the Text & Fonts settings to avoid re-generating the config.
- Enable `fonts.fontconfig.useEmbeddedBitmaps`. This makes Firefox render emojis again, but since those are bitmaps, the emojis will look pixelated/blurry when zoomed in far enough.
- Disable `fonts.fontconfig.includeUserConf` to ignore the user `font.conf`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/michaili/.config/nix/nix.conf:/nix/store/gs1xp2l02p9mvgrmrxvxg60c87bxwirx-plasma-workspace-6.6.3/etc/xdg/nix/nix.conf:/nix/store/jiwq3wv6blg0m3djh0q3zm1r9pwwls1j-kglobalacceld-6.6.3/etc/xdg/nix/nix.conf:/nix/store/ljkzqlp40ga335xafy1h3wr4s07ykn91-baloo-6.24.0/etc/xdg/nix/nix.conf:/home/michaili/.config/kdedefaults/nix/nix.conf:/home/michaili/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/michaili/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/michaili/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/michaili/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mh58z81w3jic0pla0j4yh5sq7ydc2kvy-lix-2.94.0/share`
 - nixpkgs: `/nix/store/rbbdbmgwziqkgsl73sh99kyds667f39g-input-farm/nixpkgs`

### Notify maintainers

@K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504527
