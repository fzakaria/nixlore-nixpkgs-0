From: "ASGPIPO" <ASGPIPO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zcode: init at 3.11.2
Date: Sun, 06 Sep 2026 01:57:40 +0000
Message-ID: <560391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560391
X-GitHub-Login: ASGPIPO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds [ZCode](https://zcode.z.ai), Z.AI's official desktop harness for GLM coding models. Upstream ships prebuilt Electron binaries only (deb/rpm/AppImage on the [download page](https://zcode.z.ai/en#all-downloads)), so this packages the official deb with autoPatchelf, following the same pattern as `feishu` and `hakuneko`:

- `dpkg --fsys-tarfile | tar` unpack (deb contains a setuid chrome-sandbox)
- `makeShellWrapper` + `gappsWrapperArgs`, adds `--ozone-platform-hint=auto --no-sandbox` (no SUID sandbox env on NixOS)
- desktop entry rewritten to `zcode`, hicolor icons installed
- both `x86_64-linux` and `aarch64-linux` from official CDN debs

Also adds `asgpipo` to the maintainer list.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux platforms that are statically linked, does the package work there too? (n/a)
- [x] Tested basic functionality: app launches, host process and UI work (tested locally on NixOS + niri/Wayland)
- [ ] Tests are included or not necessary (no test suite for a binary distribution)
- [x] Tested that the package builds via `nix-build -A zcode`
- [ ] Tested execution of all binary artifacts
- [ ] Determinism: sources are version-pinned official CDN debs with fixed SRI hashes
- [x] Added a release notes entry if required — not required (new package)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560391
base-commit: de0ba0a81b0f6eed798a97fdec6f03a754b9d966
