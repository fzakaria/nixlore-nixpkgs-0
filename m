From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Thu, 23 Jul 2026 12:39:22 +0000
Message-ID: <537215.c5058477606@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5058477606
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minegameYTB Yes, please — go ahead and add me to `meta.maintainers`. I'll take care of the `maintainer-list.nix` entry if it's not there by the time this lands.

@diwangs I verified your points empirically against a live 1.24012.0 install (NixOS, GNOME Wayland, Electron 42.7.0 / Chrome 148) — ELF `NEEDED` scan, dlopen-soname strings in the binary, `/proc/*/maps` + fd inspection of the running processes, and a grep through the extracted asar:

- **libayatana-appindicator — you're right, fully droppable.** No dlopen soname in the binary, never mapped in any live process, yet the tray works: Electron registers the StatusNotifierItem natively over DBus (SNI path `/StatusNotifierItem`, no ayatana involved). I've dropped it from my derivation.
- **pipewire — it is actually used.** `libpipewire-0.3.so.0` is a dlopen soname in the main binary (Chromium's portal screencast path), and the main process calls `desktopCapturer.getSources()` for Computer Use screenshots. On Wayland that resolves through PipeWire, so it belongs in the runpath. (Caveat: I couldn't observe it mapped live — it only loads during an active capture.)
- **libnotify — more than conservative: it's live.** Not in any `NEEDED` (confirmed), but dlopen'd and currently mapped in the running main process. Same for libsecret.
- **libXtst** — agreed: no soname string, never mapped; dropped it too.
- **`--ozone-platform-hint`** — on this build it doesn't look inert: launched with `--ozone-platform-hint=auto`, the child processes get a resolved `--ozone-platform=wayland` and the main process holds only `wayland-0` sockets, no X11. I can't fully rule out Electron 42 auto-detecting Wayland on its own (the app's JS never touches ozone switches), but `NIXOS_OZONE_WL` wouldn't help here regardless — that's consumed by nixpkgs' electron wrapper scripts, not by a bundled binary.
- **qemu_kvm** — agreed, `hostCpuOnly` cuts it to 2 softmmu targets (vs ~30).
- **Chunked main process confirmed**: `index.js` is now a 773-byte Sentry shim requiring `index.chunk-<hash>.js` (5.2 MB), plus ~87 content-hashed renderer chunks — asar patches need to grep across the tree rather than target `index.js`.

Having a second co-maintainer on nixpkgs-unstable + GNOME Wayland sounds great to me.
