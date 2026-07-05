From: "glamberson" <glamberson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lamco-rdp-server: init at 1.4.4
Date: Sun, 05 Jul 2026 04:42:33 +0000
Message-ID: <538578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538578
X-GitHub-Login: glamberson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds lamco-rdp-server, a native Wayland RDP server built on IronRDP. It uses
xdg-desktop-portal for screen capture and input injection and works with any
Wayland compositor supporting the RemoteDesktop and ScreenCast portals (GNOME,
KDE, Sway, Hyprland). Features H.264 (AVC420/AVC444) with optional VA-API,
a configuration GUI, clipboard, and audio.

- Vendored, offline Rust build (`cargoVendorDir = "vendor"`; the release tarball
  ships `vendor/` and `.cargo/config.toml`).
- License is BUSL-1.1 (source-available, not OSI/FOSS) -> `lib.licenses.unfreeRedistributable`
  (converts to Apache-2.0 on the change date; users set `allowUnfree`).
- Small cros-libva VP9 compat patch for libva >= 2.22.

### Things done

- Built on x86_64-linux (NixOS): `NIXPKGS_ALLOW_UNFREE=1 nix-build -A lamco-rdp-server`
  succeeds; `result/bin/lamco-rdp-server --version` prints `1.4.4`.
- Unfree, so ofborg/Hydra will not build it; built and ran locally.
- New leaf package: nothing depends on it (no `nixpkgs-review` reverse deps).
- Formatted with `nixfmt-rfc-style`.
- Added myself (glamberson) to maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538578
base-commit: d407951447dcd00442e97087bf374aad70c04cea
