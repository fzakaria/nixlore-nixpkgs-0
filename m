From: "surajssc1232" <surajssc1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] torflix: init at 0.4.1
Date: Mon, 10 Aug 2026 22:09:38 +0000
Message-ID: <551291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551291
X-GitHub-Login: surajssc1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

`torflix` is a terminal TUI for streaming movies and shows directly from magnet links and torrents, powered by an embedded rqbit BitTorrent engine and mpv/vlc.

- Search torrents from multiple built-in indexers (or Prowlarr/Jackett)
- Stream with mpv/vlc in seconds — no separate daemon needed
- Filter, sort, and preview torrent file lists before streaming
- Permanent download mode to `~/Downloads/torflix`

## Package info

- **Homepage**: https://github.com/surajssc1232/torflix
- **License**: MIT
- **Maintainer**: @surajssc1232

## Build notes

- Uses system OpenSSL via `pkg-config` (`OPENSSL_NO_VENDOR=1` overrides the vendored feature in Cargo.toml)
- Pure Rust TLS (`minreq` with `https-rustls-probe`) — no system TLS deps beyond OpenSSL
- `cargoLock.lockFile` used (all deps from crates.io registry)
- `platforms = lib.platforms.linux` (rqbit's embedded engine targets Linux; macOS untested)

## Testing
```
nix-build -A torflix  # builds and tests pass on x86_64-linux
```
- [x] `nix-build -A torflix` passes
- [x] `meta.license` set
- [x] `meta.maintainers` set
- [x] Added to `maintainers/maintainer-list.nix`
- [x] Uses `pkgs/by-name` structure

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551291
base-commit: 748cba8d9795f259a786f5fd165883412ec2e094
