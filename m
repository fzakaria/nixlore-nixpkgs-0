From: "Mudb0y" <Mudb0y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MATE desktop and nixosTests.mate fail to evaluate: mate-themes was removed but the module still installs it
Date: Sat, 01 Aug 2026 16:38:00 +0000
Message-ID: <548127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548127
X-GitHub-Login: Mudb0y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`gtk-engine-murrine: drop with all themes` (#544598, merged 2026-07-29) removed `mate-themes` along with every other reverse dependency of `gtk-engine-murrine`, replacing it with a `throw` in `pkgs/top-level/aliases.nix`.

The NixOS MATE module was not updated: [`nixos/modules/services/x11/desktop-managers/mate.nix#L89`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/mate.nix#L89) still lists `mate-themes` in the packages it adds to `environment.systemPackages`.

As a result, any configuration with `services.xserver.desktopManager.mate.enable = true` now aborts during evaluation, and so does `nixosTests.mate`. This is already in the `nixos-unstable` channel (`26.11.20260730.1559d3d`).

### Steps to reproduce
```
nix-build '<nixpkgs>' -A nixosTests.mate
```
or any system configuration that enables the MATE desktop manager.

### Actual result
```
… while evaluating the option `nodes.machine.environment.systemPackages':

… while evaluating definitions from `nixos/modules/services/x11/desktop-managers/mate.nix':

error: 'mate-themes' has been removed because it depended on 'gtk-engine-murrine',
which was removed because it was unmaintained upstream and depended on GTK 2.
```
### Expected result

The MATE desktop manager, and the MATE VM test, evaluate and build.

### Possible fixes

Either drop the `mate-themes` line from the module, or restore the package. `mate-themes` does not actually need murrine to build: the dependency was only listed in `propagatedUserEnvPkgs`, i.e. a runtime hint for GTK2 applications. `gtk_engines`, which was in `buildInputs`, has also been removed and is likewise unnecessary.

I have been running the 3.22.26 derivation locally with both inputs deleted and nothing else changed. It builds and installs all twenty themes, the Marco/Metacity decorations and the ContrastHigh icon theme; only the GTK2 half of the theme set loses its engine. This mirrors the approach already taken for other themes in #547796, #547751, #547790 and #547916.

Restoring the package is the option that preserves the high-contrast themes (`ContrastHigh`, `HighContrast`, `HighContrastInverse`), which matter for accessibility, and it is also what the MATE control centre expects to find.

### Notify maintainers

@bobby285271 @romildo (MATE team), @LordGrimmauld @dramforever (#544598)

### Metadata

nixpkgs revision 1559d3daa3ecc813a650b79375ea61b6741b8746 (nixos-unstable, 26.11.20260730), x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548127
