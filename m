From: "layzyoldman" <layzyoldman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vesta-viewer: fix crash on File > Save/Export
Date: Sat, 18 Apr 2026 23:55:39 +0000
Message-ID: <511270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511270
X-GitHub-Login: layzyoldman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The Problem
Running `journalctl -f` and VESTA yields
```console
nixos systemd[1532]: Started VESTA - VESTA.
```
When pressing `File > Save/Export` buttons, 
```console
nixos VESTA-gui[6483]: No GSettings schemas are installed on the system
nixos kernel: traps: VESTA-gui[6483] trap int3 ip:7f8cc3fc116f sp:7ffdd0022150 error:0 in libglib-2.0.so.0.8600.3[6f16f,7f8cc3f75000+aa000] 
nixos systemd-coredump[6649]: Process 6483 (VESTA gui) of user 1000 terminated abnormally with signal 5/TRAP, processing...
```

### The Cause
When clicking any of the buttons, VESTA calls `GtkFileChooserDialog`, which instantiates a `GSettings` object (`org.gtk.Settings.FileChooser`). On NixOS, schemas are not at standard FHS paths, causing GLib to call `g_error()`, which invokes `G_BREAKPOINT()` and crashes.

### The Fix
Fixed by adding `wrapGAppsHook3` and `gsettings-desktop-schemas` to `buildInputs` so `XDG_DATA_DIRS` is correctly set to include the schema paths at runtime. Since `wrapGAppsHook3` changes `argv[0]`, resource files (`img/`, `*.ini`, `*.dat`) that VESTA resolves relative to `argv[0]` are additionally symlinked into `$out/bin/`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511270
base-commit: bf046f400f32ac7cea8de2b4d0e3f1e52b56d5d6
