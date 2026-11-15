From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bambu-studio: fix missing web device_page
Date: Sun, 15 Nov 2026 12:12:41 +0000
Message-ID: <588571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588571
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation

In Bambu Studio `02.08.00.50`, opening the filament management interface or device view triggers the following error:

Error opening file /nix/store/...-bambu-studio-02.08.00.50/share/BambuStudio/web/device_page/dist/index.html: No such file or directory

When upgrading to `02.08.00.50`, the upstream frontend build was patched out (`patches/no-device-web-node-download.patch`) because upstream's CMake downloaded Node.js and pnpm at configure time and attempted to run `pnpm install` during the build, which is not permitted in the Nix sandbox. Consequently, the runtime web bundle in `share/BambuStudio/web/device_page/dist/` was missing entirely from the final package output.

### Solution

- Built `device_page` in a dedicated `passthru.device_page` derivation using `fetchPnpmDeps`, `pnpmConfigHook`, and `pnpm_10`.
- Copied the compiled `dist/` bundle into `$out/share/BambuStudio/web/device_page/dist` during `postInstall`.

Cc maintainers: @zhaofengli @dsluijk @miniharinn @liberodark

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Verified `device_page` web bundle compiles hermetically with `fetchPnpmDeps`.
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588571
base-commit: fa2424f949f037a9357e63087028397a83873b3b
