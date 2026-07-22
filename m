From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Wed, 22 Jul 2026 20:09:30 +0000
Message-ID: <537215.c5050937127@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5050937127
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came here after independently packaging the same official `.deb` for NixOS — sharing results, since they suggest this PR can be simplified a fair bit. Tested on NixOS 26.05, GNOME on Wayland, NVIDIA, x86_64: Chat, Code, keyring (gnome-keyring) and the **Cowork VM all work without the FHS env layer** — a plain `autoPatchelfHook` derivation over the deb is sufficient.

**1. The `buildFHSEnv` layer appears unnecessary.** The asar retarget you already do covers exactly what the FHS symlinks provide (`/usr/share/OVMF/*`, `/usr/{bin,libexec}/virtiofsd`), so the FHS layer duplicates it. Chromium falls back to the user-namespace sandbox without the SUID helper, and the VM boots with plain rpath-patched binaries. Evidence — qemu as spawned by the app under the non-FHS package:

```
qemu-system-x86_64 -name claude-cowork-vm -sandbox on,… -machine q35,accel=kvm,…
  -drive if=pflash,readonly=on,file=/nix/store/…-OVMF-202602-fd/FV/OVMF_CODE.fd
  chardev socket,id=virtiofs0,path=$XDG_RUNTIME_DIR/cowork-vm-*/virtiofsd-0.sock   # nixpkgs virtiofsd
```

Dropping FHS removes the bwrap layer (no `--dev-bind` juggling — `/dev/kvm` and `/dev/vhost-vsock` are directly visible), shrinks the closure, and avoids bubblewrap/portal edge cases.

**2. `LD_LIBRARY_PATH` in the wrapper leaks into every child** — MCP servers, `git`, spawned Code sessions inherit it: classic "works in the app, breaks a child binary" territory. `runtimeDependencies` (rpath) covers the dlopen cases without leaking; `/run/opengl-driver` needs no hardcoding either — nixpkgs `libglvnd` in the rpath resolves vendor ICDs there by itself.

**3. Runtime bits missing here that we found necessary/valuable:** `wrapGAppsHook3` (GSettings — GTK file dialogs); rpath: `pipewire` (screenshare), `libayatana-appindicator` (tray), `wayland` + `--ozone-platform-hint=auto` (native Wayland; the `com.anthropic.Claude` app_id then matches the .desktop for dock grouping), `xorg.libXtst`, `libnotify`; `qemu_kvm` instead of full `qemu` trims the closure.

**4. Worth a comment in package.nix:** the bundled `resources/virtiofsd` is only used when `/etc/os-release` says Ubuntu 22.x — everywhere else the app resolves virtiofsd exclusively from the `/usr/{libexec,bin}` candidates your retarget replaces. The virtiofsd retarget is load-bearing, not belt-and-suspenders: without it the probe returns `yukonSilver: unsupported` and the "On your computer" option disappears entirely. (Learned the hard way by "simplifying" it away.)

Also: 1.24012.0 is current as of today — `update.sh` picks it up cleanly.

Full working non-FHS derivation for reference: https://gist.github.com/ooonea/47049c73a27f0b2a74cf650c6b1f5089. Happy to test iterations of this PR on NixOS 26.05 / GNOME Wayland / NVIDIA.

_Analysis assisted by Claude Code (Claude Fable 5)._
