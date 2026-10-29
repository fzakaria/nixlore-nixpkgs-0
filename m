From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stretchly: 1.19.0 -> 1.22.1
Date: Thu, 29 Oct 2026 11:26:19 +0000
Message-ID: <580474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580474
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump stretchly to the latest upstream release.

Supersedes #474659 (hash-only bump: it leaves aarch64-linux on the x86_64 tarball and the autostart entry pointing at bare electron).

Changelog: https://github.com/hovancik/stretchly/blob/v1.22.1/CHANGELOG.md

Upstream requires electron `^43.4.0`; nixpkgs `electron` is 43.8.3. The icon hash is unchanged.

Packaging changes needed by the new version:

- Since 1.21.0 the app bundles the native module `node-desktop-idle-v2` (natural breaks / Wayland idle detection) and imports it unconditionally. The previous single x86_64 tarball would therefore crash at startup on aarch64-linux, so `src` now selects the upstream `-arm64` tarball there, `meta.platforms` lists the two supported systems, and `meta.sourceProvenance` declares `binaryNativeCode`.
- The `.node` files link against `libstdc++.so.6`; added `autoPatchelfHook` with `stdenv.cc.cc` so they don't rely on Electron happening to have it loaded already.
- Since 1.20.0 the autostart entry is created from the `openAtLogin` setting at startup. `auto-launch` uses `process.execPath`, i.e. the bare electron binary, so the entry launched Electron's default app instead of Stretchly (pre-existing, but now hit automatically). `app.asar` is patched (same approach as `morgen`) to point it at `$out/bin/stretchly`, and to rewrite the entry on every start while enabled so it follows the current store path after upgrades.
- `nix-update-script` only updates one hash, so it has been replaced with an update script that refreshes both per-system hashes and the icon.

Notes for users:

- On Wayland, idle detection for natural breaks reads `/dev/input` directly, so the user needs to be in the `input` group (upstream README).
- If `~/.config/autostart/stretchly.desktop` is read-only (e.g. managed by home-manager) and `openAtLogin` is enabled in Stretchly, each start logs a harmless `EACCES` warning; the app keeps running.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (evaluated; arm64 tarball contents verified, not built)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (x86_64-linux on Xvfb: starts, loads `desktopIdle.node`, idle monitoring starts, `stretchly mini` opens a break window, autostart entry points at the wrapper and is refreshed from a stale path)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580474
base-commit: e29b1f19a71953c56d0b94f17e5fba37f3230048
