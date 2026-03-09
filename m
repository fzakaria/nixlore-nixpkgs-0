From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/amnezia-vpn: incorrect icon path
Date: Mon, 09 Mar 2026 15:42:46 +0000
Message-ID: <498270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498270
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `.desktop` file for the `amnezia-vpn` package contains an invalid, hardcoded path for the `Icon` key.

Currently, it points to a non-existent `pixmaps` directory in the Nix store:
`Icon=/nix/store/<hash>-amnezia-vpn-<version>/share/pixmaps/AmneziaVPN.png`

However, the icon is actually installed in the standard hicolor directory:
`$out/share/icons/hicolor/512x512/apps/AmneziaVPN.png`

Because of this path mismatch, standard application launchers (like Rofi, Wofi, or standard DE menus) fail to find and display the application icon.

### Steps to reproduce

1. Install `amnezia-vpn` (e.g., via `environment.systemPackages` or `programs.amnezia-vpn.enable`).
2. Read the generated desktop file: `cat /run/current-system/sw/share/applications/AmneziaVPN.desktop | grep "Icon="`
3. Observe that the path points to a non-existent `share/pixmaps/AmneziaVPN.png` file.
4. Open an application launcher (e.g., Rofi) and search for Amnezia VPN; observe that the icon is completely missing.

### Expected behaviour

The `.desktop` file should follow the Freedesktop standard and simply use the icon name without an absolute path or extension.  I suppose it should be: `Icon=AmneziaVPN`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I use Hyprland and install the client via `programs.amnezia-vpn.enable`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`

### Notify maintainers

@kaeeraa @s0me1newithhand7s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498270
