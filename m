From: "nmoya" <nmoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vpxtool: init at 0.33.4
Date: Sun, 12 Jul 2026 00:53:29 +0000
Message-ID: <540916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540916
X-GitHub-Login: nmoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add vpxtool, a terminal-based frontend and utility suite for the Visual Pinball ecosystem.

This package builds vpxtool from source with rustPlatform.buildRustPackage and installs one public executable: vpxtool.

Tables, ROMs, and the Visual Pinball executable are not packaged. Users must provide their own .vpx tables, PinMAME ROMs, and vpinball executable where required by vpxtool commands. Runtime configuration remains managed by vpxtool through its normal config file under the user's platform-specific configuration directory.

The upstream source is pinned to release v0.33.4. Upstream Cargo metadata declares the package as MIT licensed, so the nixpkgs package uses lib.licenses.mit.

The package enables upstream cargo tests and a version install check.

It has been built and smoke-tested on x86_64-linux with:
  nix-build -A vpxtool
  ./result/bin/vpxtool --version

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]
  - [x] Package build and upstream cargo tests: `nix-build -A vpxtool --no-out-link`
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality
- [ ] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`: `./result/bin/vpxtool --version`
- Nixpkgs Release Notes:
  - [ ] Package update: when the change is major or breaking
- NixOS Release Notes:
  - [ ] Module addition: when adding a new NixOS module
  - [ ] Module update: when the change is significant
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs
- [x] Follows the [automation/AI policy]

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540916
base-commit: 3b32825de172d0bc85664f495edb096b10862524
