From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] dupeguru: 4.3.1 -> 4.3.1-unstable-2026-01-06, fix build, update license, build docs from source, migrate to pkgs/by-name
Date: Wed, 04 Mar 2026 03:23:18 +0000
Message-ID: <496465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496465
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Dupeguru Updates

#### Migration to pkgs/by-name
- I have migrated the package from `pkgs/applications/misc` to `pkgs/by-name`.

#### Fix Build
- `dupeguru` was overriding `python3Packages` to `python311Packages` in `all-packages.nix`. This breaks the package as it depends on `sphinx` for documentation generation, which has since dropped support for `python311`.
- To overcome this, I have removed the requirement to use `python311`, so the package now uses the default `python313`.

#### Update: 4.3.1 -> 4.3.1-unstable-2026-01-06
- The version bump of `python` from `311` to `313` has required using the unstable version of `dupeguru`.

#### Update License
- The package is currently in `nixpkgs` as `BSD`, but [upstream changed]( https://github.com/arsenetar/dupeguru/commit/bb9908abb4c25c9cf99bb78414059115475c947a) the license to `GPLv3` in 2015, long before v4.3.1.

#### Build Documentation from Source
- Presently, if you click on the help button in the UI, it takes you to a webpage with out of date documentation. By enabling the building of documentation from source, the documentation presented in the UI matches the version of the package used and it negates the need for internet access.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496465
base-commit: 107512e837b0123aa0956d6b5bbdce5293c6ccab
