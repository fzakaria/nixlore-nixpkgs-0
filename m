From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hyprland: crash (segfault) at launch on nixos-unstable `17f6bd1`
Date: Tue, 29 Jul 2025 05:37:23 +0000
Message-ID: <429271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429271
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Using `nixos-unstable` revision `17f6bd177404d6d43017595c5264756764444ab8` or later as `nixpkgs` makes Hyprland crash with a segmentation fault at startup (Immediately after `exec uwsm start default`). In the provided reproduction steps, `TTY1` should shortly crash after login, and immediately restart again, showing the login prompt once more.

EDIT: This is an exhaustive list of all revisions that are affected by the issue:
- `17f6bd177404d6d43017595c5264756764444ab8` (oldest)
- `dc9637876d0dcc8c9e5e22986b857632effeb727`
- `94def634a20494ee057c76998843c015909d6311` (newest)

EDIT 2: `94def634a20494ee057c76998843c015909d6311` is an atypical one; It includes the new kernel `6.16`, so I thought maybe that'd help. But instead, Hyprland still crashes, this time in a different manner:
- The usual welcome & login prompt:
  ```
  <<< Welcome to NixOS ... - tty1 >>>
  
  Run 'nixos-help' for the NixOS manula.
  
  ... login:
  ```
  On kernel ver. `6.15.8`, this shows up after all the systemd logs has stopped printing out, as usual. On kernel ver. `6.16`, this welcome message gets printed in the middle of the many systemd logs being printed, which end up getting pushed so high up above I thought the welcome message never shows up (and so I thought I couldn't log in via TTY1 at all). After realising this, standard input was still accepting my username and password, so I attempted to log in, but the issue still persists, albeit this time it doesn't refresh the TTY and show the login prompt again.

### Steps to reproduce

1. Pin `nixos-unstable` to `17f6bd177404d6d43017595c5264756764444ab8`, which is the oldest bad revision:
```nix
inputs.nixpkgs.url = "github:nixos/nixpkgs/17f6bd177404d6d43017595c5264756764444ab8";
```
2. Have this somewhere in the NixOS configuration.
```nix
programs.hyprland = {
  enable = true;
  withUWSM = true;
  xwayland.enable = true;
  package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
  portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
};

```
Where the `hyprland.package` and `portalPackage` is using this in `flake.nix`:
```nix
inputs.hyprland.url = "github:hyprwm/Hyprland";
```
4. Add this code in the shell profile
```bash
if uwsm check may-start; then
    exec uwsm start hyprland-uwsm.desktop
fi
```
5. Rebuild the system and switch to it.
6. Restart the system, and log in to TTY1.

Should these be insufficient as a reproducer, consider [my complete NixOS configuration repository](https://github.com/fdnt7/nix-config). Swapping the commented states of [these two lines](https://github.com/fdnt7/nix-config/blob/main/flake.nix#L12-L13) should serve as a minimal reproducer.

### Expected behaviour

After login in TTY1, Hyprland should launch.

### Screenshots

_No response_

### Relevant log output
```console
// sent as attachments in "Additional context" as there are more than one relevant log outputs.
```
### Additional context

Relevant log outputs:
- [`hyprland --version`](https://github.com/user-attachments/files/21480677/hyprland-version.txt)
- [`hyprlandCrashReport2777.txt`](https://github.com/user-attachments/files/21480675/hyprlandCrashReport2777.txt)
- [`hyprland.log`](https://github.com/user-attachments/files/21480678/hyprland.log) (from `$XDG_RUNTIME_DIR/hypr/$(env ls -t $XDG_RUNTIME_DIR/hypr/ | head -n 1)/hyprland.log`)
- [`systemctl --user status "wayland-wm@hyprland\\x2duwsm.desktop.service"`](https://github.com/user-attachments/files/21480676/systemctl.log)
- [`journalctl --user -xeu "wayland-wm@hyprland\\x2duwsm.desktop.service"`](https://github.com/user-attachments/files/21480679/journalctl.log)
- [`nvd-7fd36ee-7fd36ee.txt`](https://github.com/user-attachments/files/21480680/nvd-7fd36ee-7fd36ee.txt) (`nvd` diff between the old and new `nixos-unstable` revisions)

Personal observations:
- Using `nixos-unstable` revision `7fd36ee82c0275fb545775cc5e4d30542899511d`, it was the last revision that Hyprland starts up normally without any changes to any other inputs, which is why I suspected that the problem is in `nixos-unstable` revision `17f6bd177404d6d43017595c5264756764444ab8`.
- I have noticed that while in `7fd36ee82c0275fb545775cc5e4d30542899511d`, `lspci` is available in `PATH` without additionally installing any packages; in `17f6bd177404d6d43017595c5264756764444ab8`, `lspci` is unavailable, and had to be installed externally via `environment.systemPackages = [pkgs.pciutils];`. However, even after adding the package to the system, the problem persists. After looking at the `nvd` output, I am still unsure as to what could be causing the issue exactly: The kernel version weren't updated (still `6.15.8`; I am using `boot.kernelPackages = pkgs.linuxPackages_latest;`, nor does `Hyprland`, or `aquamarine`). Only `hyprlang` and `hyprsunset` which I do not think is the root cause.
- I have noticed the `[ERR] Unknown layout!` in `hyprland.log`, and initially thought it was the issue. But after changing `general:layout` to `dwindle` (from `scrolling`), that one error output line is removed, but the problem still persists. I have also noticed this:
  ```
  ก.ค. 29 11:06:30 cuties-only uwsm_hyprland-uwsm.desktop[2819]: pcilib: Error reading /sys/bus/pci/devices/0000:00:08.3/label: Operation not permitted
  ```
  In both `journalctl` and `systemd` logs, although I am unsure what it exactly means, or if it is related to this issue.

- I have tried launching Hyprland in various ways: simply running `Hyprland` or `exec uwsm start hyprland-uwsm.desktop` in `TTY1` after login, using a display manager (`SDDM`); The problem still persists in all of them: using `SDDM` specifically, it won't display any error messages, but it will simply redirect to a blank screen with a blinking cursor at the top left after login.
- I have seen and read up on https://github.com/NixOS/nixpkgs/issues/429142, https://github.com/hyprwm/Hyprland/discussions/11256 and https://github.com/hyprwm/Hyprland/discussions/10248. I am not sure how relevant they are to this issue, but I'll mention them here just in case.

In any case, here are my brief hardware specifications, if it turns out to be a driver issue:
- Laptop: `ASUS TUF Gaming A16 FA617NS_FA617NS`
- CPU: `AMD Ryzen 7 7735HS`
- dGPU: `AMD Radeon RX 7600S`
- iGPU: `AMD Radeon 680M`

I'm more than happy to provide more system information and logs, if necessary. Thank you maintainers for taking a look at this bug report in advance.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11.20250726.17f6bd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source`

### Notify maintainers

@donovanglover @fufexan @JohnRTitor @khaneliman @NotAShelf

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429271
