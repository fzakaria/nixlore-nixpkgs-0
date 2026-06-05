From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Fri, 05 Jun 2026 20:22:47 +0000
Message-ID: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Since I switched from 25.11 to 26.05 and rebooted, I've been experiencing serious visual corruption affecting multiple applications, notably kitty and VS Code. The issue started happening immediately after the switch and reboot.

Affected apps: Kitty, VS Code, Delta Chat, Freetube (all running native Wayland)

I'm not sure what is responsible for the problem and where I'm supposed to report it (Nix? Wayland? WM? The affected apps?), so I apologize if this is the wrong place.

I don't know much about Nix or graphical stuff but I'd be happy to test things to identify the cause of the problem if it'd help.

## Expected behavior

Applications render text normally.

## Actual behavior

- Some applications render correctly.
- Some applications render correctly at first, then later become visually corrupted (kitty)
- Some applications are partially visually corrupted from the start (VS Code)

## Examples

### Kitty (`kitty` package)

Kitty renders correctly on launch, but some commands cause visual corruption:

`git status`:
https://github.com/user-attachments/assets/1f3559fe-499d-47b5-b4c3-d216083e9ff3
https://github.com/user-attachments/assets/bd3743cd-ccd7-4dd7-8716-3006e2bcd07e
The output blinks between color + red and color + black.

`fastfetch`:

https://github.com/user-attachments/assets/5641c981-051c-4c17-ae5b-215d544dfb91

The output also blinks between white and black.

- The problem is only graphical, copying the gibberish and pasting it in an unaffected application shows the correct output.
- The problem affects kitty regardless of the shell (tested both nushell and zsh).
- The TTY is unaffected when running the same commands.
- **Workaround**: Launching kitty with `LIBGL_ALWAYS_SOFTWARE=1 kitty` (no visual corruption noticed thus far)

### VS Code (`vscode-with-extensions` package)

https://github.com/user-attachments/assets/543228ac-cfdd-4d04-96ee-d3fd5c6c2776

- The visual corruption occasionally shifts, some lines are sometimes legible while others are not.
- **Workaround**: Launching VS Code with `code --disable-gpu` (no visual corruption noticed thus far)

## System Information
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.05 (Yarara), 26.05.1183.6b316287bae2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/qxz469l4pfyg9i0ssch3jwll7k5faq6m-nixos-26.05/nixos`
```
```
WM: Sway 1.11 (Wayland)
CPU: Intel(R) Core(TM) i5-2540M (4) @ 2.60 GHz
GPU: Intel 2nd Generation Core Processor Family Integrated Graphics Controller @ 1.30 GHz [Integrated]
```
- configuration.nix: https://github.com/Phantomwise/dotfiles-nix/blob/main/nix/etc/nixos/configuration.nix
- No flakes (the `flake.nix` in the repo is inactive)

**Edit**: Found two more affected apps: Delta Chat and Freetube. Both have visual corruption when run normally, but no visual corruption when run with `--disable-gpu`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528561
