From: "durable-vest" <durable-vest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hyprland: XDG_CURRENT_DESKTOP set to start-hyprland when starting with UWSM
Date: Fri, 02 Jan 2026 21:25:36 +0000
Message-ID: <476375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476375
X-GitHub-Login: durable-vest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using `uwsm start hyprland-uwsm.desktop` to start Hyprland, `XDG_CURRENT_DESKTOP` is set to `start-hyprland` instead of `Hyprland`. This creates the following error notification on startup

> Your XDG_CURRENT_DESKTOP environment seems to be managed externally, and the current value is start-hyprland.
> This might cause issues unless it's intentional.

[link to screenshot of notification](https://github.com/user-attachments/assets/d4e41bb2-3fe3-4793-934c-3be68a192a1c)

### Workaround
Use `uwsm start -eD Hyprland hyprland.desktop` instead to force `XDG_CURRENT_DESKTOP` to be `Hyprland`

### Steps to reproduce

1. Add the following to `configuration.nix`
```nix
programs.hyprland = {
  enable = true;
  withUWSM = true;
};
```
2. `nixos-rebuild switch` and reboot
3. Start Hyprland from the tty using `uwsm start hyprland-uwsm.desktop`

### Expected behaviour

Hyprland should be started with `XDG_CURRENT_DESKTOP` set to `Hyprland`

### Screenshots

https://github.com/user-attachments/assets/d4e41bb2-3fe3-4793-934c-3be68a192a1c

### Relevant log output
```console
N/A
```
### Additional context

Related:
[#471800: nixos/hyprland: Use start-hyprland for starting hyprland](https://github.com/NixOS/nixpkgs/issues/471800)
[#474174: nixos/uwsm: set default for waylandCompositors](https://github.com/NixOS/nixpkgs/pull/474174)
[#475077: hyprland: 0.52.2 -> 0.53.0](https://github.com/NixOS/nixpkgs/pull/475077)
[hyprwm/Hyprland#12661: "Hyprland was started without start-hyprland..." error on startup when using NixOs and withUWSM](https://github.com/hyprwm/Hyprland/discussions/12661)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@khaneliman @JohnRTitor @NotAShelf @donovanglover @fufexan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476375
