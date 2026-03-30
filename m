From: "DavidPD" <DavidPD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: Appears as "electron" After Launch
Date: Mon, 30 Mar 2026 19:02:49 +0000
Message-ID: <505078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505078
X-GitHub-Login: DavidPD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After launching obsidian the panel icon appears as the generic "wayland" icon and using `qdbus org.kde.KWin /KWin org.kde.KWin.queryWindowInfo` (assuming you're using KDE Plasma, I'm sure similar tools exist for other window managers) reports the `desktopFile`, `resourceClass`, and `resourceName` as "electron" instead of "obsidian"

This interferes with some window-switching scripts I use and makes my panel confusing if other applications behave similarly.

### Steps to reproduce

1. Add `obsidian` to your `environment.systemPackages` & rebuild
2. Launch obsidian and wait for the application to load
3. Observe the application icon in app switchers, alt-tab, panels, etc. is not the Obsidian icon
4. Assuming you're running KDE Plasma run `qdbus org.kde.KWin /KWin org.kde.KWin.queryWindowInfo` (or find something similar for your system such as `ydotool click`) and select the obsidian window. Note that the window info reports "electron" instead of "obsidian" in several places.

### Expected behaviour

Obsidian windows should retain the original Obsidian icon and window properties.

### Screenshots

https://github.com/user-attachments/assets/5369b5d5-f3ca-462d-a7d3-06a48698c492

### Relevant log output
```console

```
### Additional context

I'm using Wayland KDE Plasma 6.6.3, if that's relevant for the window info command.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.19.10, NixOS, 26.05 (Yarara), 26.05.20260328.8110df5`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.3`
- nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`

### Notify maintainers

@ConradMearns @zaninime @kashw2 @w-lfchen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505078
