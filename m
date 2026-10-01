From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buzz-desktop: init at 0.5.26-unstable-2026-10-03
Date: Thu, 01 Oct 2026 20:31:36 +0000
Message-ID: <569165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569165
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces `buzz-desktop` (the desktop client for [Block's Buzz](https://github.com/block/buzz), a Nostr-based team chat, git, and AI-agent workspace), built fully from source.

This complements `buzz-cli` (#338902 by @sebfried) and `buzz-relay` (#569154).

### Upstream Integration:
- Built completely from source tracking commit `e982f70fba29cdaa9a8378f118a0e498537bd8db` (unstable snapshot extending release `0.5.26`).
- Bundles all native sidecars (`buzz`, `buzz-acp`, `buzz-agent`, `buzz-backend-kubernetes`, `buzz-dev-mcp`, `git-credential-nostr`) compiled from source and placed into the Tauri application bundle.
- Builds frontend via `pnpmConfigHook`, `fetchPnpmDeps`, and `nodejs_24`.
- Offline speech recognition engine linked via pre-fetched `sherpa-onnx` native archives with clear `meta.sourceProvenance` attribution.

### Packaging details:
- Standard RFC 140 layout: `pkgs/by-name/bu/buzz-desktop/` (`package.nix`, `frontend.nix`, `sidecars.nix`, `sherpa-onnx.nix`).
- Formatted with RFC 166 style (`nixfmt`).
- Linters checked: `deadnix` and `statix` pass with 0 warnings.
- Uses `cargo-tauri.hook` with `wrapGAppsHook3`, GStreamer multimedia plugins (`gstreamer`, `gst-plugins-base`, `gst-plugins-good`, `gst-libav`), `webkitgtk_4_1`, `glib-networking`, and `gtk3`.
- Isolates `GST_REGISTRY_1_0` to a private user cache path to prevent shared registry corruption and ensure audio/video playback and WebKitWebProcess do not crash.
- Wraps runtime tools: `bash`, `git`, and `ffmpeg-headless`.
- Installs desktop entry (`Buzz.desktop` and `buzz-desktop.desktop` symlink) and HiDPI application icons.

### Tested:
- Built on `x86_64-linux` (`nix-build -A buzz-desktop` succeeded with exit code 0).
- Tested binary launch: verified clean startup, media proxy initialization on `127.0.0.1:44363`, identity synchronization, and Wayland UI rendering (`WebKitWebProcess`, `WebKitNetworkProcess`).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of `./result/bin/buzz-desktop`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Cc @sebfried

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569165
base-commit: d8f558516b1b058ec40ca36397766d7a84780028
