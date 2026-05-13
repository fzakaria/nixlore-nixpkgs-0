From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mesa-demos: split out essential utilities as mesa-utils
Date: Wed, 13 May 2026 22:59:50 +0000
Message-ID: <519946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519946
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking #515268.

Introduces a top-level `mesa-utils` package exposing the essential Mesa utility binaries (`glxinfo`, `glxgears`, `eglinfo`, `vkgears`, and the `egl*`/`es2*`/`xegl*` family — 16 binaries) so consumers that only need a utility no longer have to depend on the full `mesa-demos` closure.

### Changes

- `mesa-demos` builds two outputs (`out`, `utils`) from a single source. In `postInstall`, each of the 16 util binaries is relocated from `$out/bin/` to `$utils/bin/` via `moveToOutput`, then symlinked back into `$out/bin/`. **`mesa-demos` therefore stays a drop-in replacement** for every existing consumer — backwards compatibility is preserved.
- In-tree consumers that explicitly want only the utilities (`kinfocenter`, `kodi`, `android-studio`, `corectrl`, `gpu-viewer`, `hardinfo2`, `inxi`, `lutris-unwrapped`, `mangojuice`, `opengamepadui`, `playonlinux`, `quickemu`, `zoom-us`, `hw-probe`, the `budgie` DM module, and several Wayland/X compositor NixOS tests) switch to `mesa-utils` for the smaller closure. The graphical installation ISO and `profiles/graphical` stay on `mesa-demos` — those images already include a broad toolset and the demos are useful there.
- `driversi686Linux` exposes `mesa-utils` so 32-bit `glxinfo` remains reachable.
- The `glxinfo` alias `throw` redirects to `mesa-utils`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at \`passthru.tests\`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran \`nixpkgs-review\` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in \`./result/bin/\`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

Assisted-by: claude-code with Opus 4.7 xhigh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519946
base-commit: 452cd10fe859df9b1e49abb4afd978691b5d2b3f
