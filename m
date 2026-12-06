From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cosmic-ext-camera: init at 1.12.0
Date: Sun, 06 Dec 2026 03:35:05 +0000
Message-ID: <598187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598187
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`cosmic-ext-camera` is a camera application for the [COSMIC](https://system76.com/cosmic) desktop environment: it shows a live preview from a V4L2/libcamera device and can capture still photos. It is built on libcosmic and follows the other `cosmic-ext-*` applications already packaged in nixpkgs.

The GUI binary is `camera`; the derivation installs the desktop entry and the hicolor icons through the upstream `just install` recipe. It builds against the system `libcamera` and GStreamer rather than bundling them, and `libcosmicAppHook` is used so that resources, the desktop file and the icon theme are set up as for other libcosmic applications.

The upstream repository used to live at `cosmic-utils/cosmic-ext-camera` and has moved to `cosmic-ext-orbit/cosmic-ext-camera`, so `src` points at the new location.

Smoke test:
```
nix build .#cosmic-ext-camera && ./result/bin/camera --version
# camera 1.12.0
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing disabled by default (check `sandbox = "relaxed"` in `nix.conf` as described in the [NixOS manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox))? (all of them except `sandbox = "relaxed"`)
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [ ] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-calling-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [ ] and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - [ ] and/or [functional tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#functional-tests)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Tested with `nixfmt`

---

Assisted-by: pi (deepseek-flash) — derivation, maintainer entry and this description were drafted with an LLM and reviewed by me; the build and the `--version` smoke test above were run locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598187
base-commit: 556cbd7fd7fdc0adfed1af002418991224e6b199
