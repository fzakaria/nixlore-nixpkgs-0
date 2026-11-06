From: "minegameYTB" <minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deezer-enhanced: build from source
Date: Fri, 06 Nov 2026 21:53:36 +0000
Message-ID: <584173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584173
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Rewrite the `deezer-enhanced` expression to build from source instead of repackaging the prebuilt `.deb`.

- Build from the upstream `v1.5.1` GitHub tag with `buildNpmPackage`.
- Use the published `@jellybrick/mpris-service` 2.1.5 tarball. The fork referenced by upstream (2.1.6) only adds type declarations and a version bump over 2.1.5, so this avoids a separate npm build and a generated lockfile.
- Use Electron 43 from nixpkgs instead of the vendored Electron 37 binary, pinned to the `electron_43` branch (43.8.3) so major upgrades are deliberate. This also removes the `knownVulnerabilities` entry for the EOL Electron 37.10.3.
- Patch the window view sizing to use `getContentBounds()` (upstream issue https://github.com/duzda/deezer-enhanced/issues/86), which is needed with Electron 38+.
- Drop the AppImage and Pacman makers, whose Git dependencies do not contain a compiled `dist`, and which are unused because only `electron-forge package` runs.
- Install the desktop entry, icons and the `deezer://` scheme handler.

Tested:

- `nix-build . -A deezer-enhanced` on x86_64-linux.
- `nixpkgs-review rev HEAD -r upstream -b master -p deezer-enhanced` on x86_64-linux.
- Headless Xvfb run: the Deezer login page renders, the MPRIS service is exposed as `org.mpris.MediaPlayer2.Deezer`, and `WM_CLASS` is `deezer-enhanced`.

AI assistance: this change was prepared with OpenCode using DeepSeek V4.1 Flash Free. The commit contains the required `Assisted-by:` trailer. The contributor reviewed the changes and is responsible for the submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584173
base-commit: 63ad6e2bb1ceed89396c029c16104ff2beb4954c
