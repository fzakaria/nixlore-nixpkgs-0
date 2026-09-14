From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] todesk: 4.7.2.0 -> 4.9.8.1
Date: Mon, 14 Sep 2026 06:40:05 +0000
Message-ID: <563106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update ToDesk from **4.7.2.0 to 4.9.8.1**, the current upstream Debian/Ubuntu x64 release, and fix the runtime issues exposed by the newer binaries.

This extends the original 4.9.6.0 update. A version/hash bump alone is insufficient, as also noted in #523167. **Outgoing control and incoming video/mouse control have now been tested successfully on NixOS with an Xorg/Xfce session.**

### Runtime dependencies

The original 4.9.6.0 investigation identified ten additional direct sonames compared with 4.7.2.0:

```
libgbm.so.1  libpng16.so.16  libxcb.so.1  libxcb-randr.so.0  libxcb-shm.so.0
libxcb-xfixes.so.0  libxcb-xkb.so.1  libxcb-util.so.1  libxcb-keysyms.so.1
libxcb-icccm.so.4
```

The package adds `libgbm`, `libpng`, `libxcb`, `libxcb-util`, `libxcb-keysyms` and `libxcb-wm` to the FHS environment.

Comparing 4.9.8.1 with 4.9.6.0 found two further direct dependencies in `ToDesk`, `ToDesk_Service` and `ToDesk_Session`: `libdbus-1.so.3` and `libpipewire-0.3.so.0`. Added `dbus` and `pipewire` to provide them. The new `libzrtc.so` dependencies (`libEGL.so.1`, `libcairo.so.2`, `libgio-2.0.so.0`, `libpango-1.0.so.0`, `libpangocairo-1.0.so.0`) already resolve through the existing packages.

### Correction: `procps` is required for incoming sessions

The previous description incorrectly said that `procps` was unused. It has been restored. Both the 4.9.6.0 and 4.9.8.1 binaries contain this command for locating Xorg's authorization file:

```sh
ps -ocmd= -p $(ps -t $(cat /sys/class/tty/tty0/active) f | awk '{if($0~"-auth") print$1}')
```

Without `ps`, the GUI and outgoing control worked, but incoming control had no desktop video or pointer movement; clicks still arrived. The daemon/session logs showed:

```
sh: line 1: ps: command not found
Authorization required, but no authorization protocol specified
Using fake capturer
```

Restoring `procps` fixed Xauthority discovery, and the incoming video/mouse test then passed. An ELF-only dependency check cannot catch this subprocess dependency. The package now documents why `procps` is present.

The redundant `bash`, `coreutils` and `glibc` arguments remain removed; these are supplied by `buildFHSEnv`'s base environment.

### Vendored libraries

Copy `libzulerLog.so` into `$out/lib`: `libzrtc.so` has no `RUNPATH`, so this transitive dependency must be available on the shared library search path. Keep the existing copies of `libmfx.so.1` and `libglut.so.3` for the same reason.

Also copy `libigdgmm.so.12` into `$out/lib`. The bundled Intel VA-API driver `iHD_drv_video.so` has an empty `RUNPATH` and otherwise cannot resolve it. This dependency issue predates the version update; successful resolution is not a claim that hardware encoding has been verified.

### GUI backend and source download

Keep `GDK_BACKEND=x11`, matching upstream's own launcher. The original investigation found a GTK/XKB startup abort without it in the FHS environment. Running the GUI through Xwayland does not establish incoming Wayland desktop support; the successful incoming test used Xorg/Xfce.

Fetch 4.9.8.1 directly from upstream with a `Mozilla` user agent: the CDN returned a JavaScript challenge to the default curl user agent. The downloaded Debian archive identifies itself as 4.9.8.1/amd64, and its SHA-256 matches the checksum published by the AUR package.

### NixOS module

- Add `LogsDirectory = "todesk"`. The daemon writes to `/var/log/todesk`, which was not writable under `ProtectSystem = "strict"`. The original 4.9.6.0 comparison observed 18 `zulerLog` exceptions without the writable directory and none with it.
- Document that the graphical client also needs `services.todesk.enable`: its wrapper bind-mounts `/var/lib/todesk`, and the service's `StateDirectory` creates that directory. Installing only the package can otherwise fail with `bwrap: Can't find source path /var/lib/todesk`.

## Verification

On x86_64-linux with 4.9.8.1:

- Package builds; `nixfmt --check` passes.
- Compared `DT_NEEDED` and RPATH/RUNPATH entries against the built 4.9.6.0 package.
- Checked all **25 regular ELF files** with `ldd` in the package's FHS environment, with executable files checked at `/opt/todesk/bin`: **zero unresolved dependencies** after adding D-Bus and PipeWire. This count excludes symlink aliases and includes the five new bundled fallback libraries.
- Isolated Xvfb smoke run: GUI rendered; daemon accepted TCP connections on `127.0.0.1:35600` and wrote `config.ini`, `reg.conf` and its log files.
- Replayed upstream's Xauthority-discovery command with only the FHS commands on `PATH`: failed without `procps`, passed after restoring it. A temporary Python/ctypes probe then successfully opened the display and captured a root-window pixel with `XGetImage`, including under `PrivateTmp=yes`, `ProtectSystem=strict` and `ProtectHome=read-only`.
- Ran the corrected GUI and daemon in the real Xorg/Xfce session. **The contributor manually confirmed outgoing control works and incoming video/mouse control works after restoring `procps`.** The initial GUI-only/Wayland testing was not sufficient to establish this.
- The original module-option documentation was checked by building `config.system.build.manual.optionsJSON` during the 4.9.6.0 work.

No NixOS VM test or permanent package test was added; temporary diagnostic harnesses were removed. Incoming Wayland control, audio, file transfer, printing and hardware encoding were not verified. GUI startup also reports missing `fusermount` and `xdg-mime` helpers; references to both commands exist in 4.9.6.0 as well, and those pre-existing helper requirements are unchanged here. No end-to-end recording is attached.

No release note is included: this is a package/runtime-fix update without a configuration migration.

### Automation disclosure

This code, commit message and PR description were prepared with assistance from **omp using `openai-codex/gpt-6-astra`**. The update commit carries an `Assisted-by:` trailer. Verification used Nix builds, `readelf`, `ldd`, systemd/journal diagnostics, Xvfb, X11 window inspection, and temporary shell/Python probes as described above. @c31io is responsible for the contribution and manually performed the end-to-end outgoing/incoming tests. Automation did not independently verify the remote client's screen or input behavior.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563106
base-commit: 506bddd54b6e64c1610760ba58cb00bc41de6e2c
