From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] audiobookshelf: clean up and modernization
Date: Sun, 18 Oct 2026 23:16:36 +0000
Message-ID: <575784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cleans up the packaging and better follows the way upstream ships. Output drops ~136 MiB -> ~74 MiB, and the client drops ~287 MiB -> ~13 MiB. The PR is split into many bite-sized (and hopefully self-explanatory) commits, but I can squash if preferred.

The notable changes:
- compiles with `tsc`
  - pulled from `typescript_5` to match upstream
  - server now runs upstream's compiled, strict-mode code
- `--only-production` was never a valid flag; replaced with `--omit=dev`
  - dev packages no longer ship
- dropped `wrapper.nix`
  - replaced with `nodejsInstallExecutables` and `makeWrapperArgs`
  - install path forced to move `$out/opt` → `$out/lib/node_modules/audiobookshelf`
  - dropped now-dead `getopt`, duplicate `python3`, and never-used `util-linux`
- client:
  - moved to `passthru` so it doesn't leak into the server's build env
  - only installs `dist`
  - builds with `--ignore-scripts`, which covers the old `CYPRESS_INSTALL_BINARY = 0`
  - dropped dead `--openssl-legacy-provider`
- meta cleanup:
  - replaced deprecated `gpl3` with `gpl3Only`
  - added `binaryBytecode` for prebuilt wasm
- new `routerBasePath` input:
  - see advplyr/audiobookshelf#3874 for context
  - defaults to `"/audiobookshelf"` to match upstream
- uses upstream's cli defaults
  - port `3333` instead of `8000`
  - host unset (`::` if ipv6 is available, else `0.0.0.0`)
  - no `--help`
  - module unaffected because it always passes `--host`/`--port`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575784
base-commit: 4b5f8b848e40a26df7a4a65930e32edd34377f41
