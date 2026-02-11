From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] command-not-found: enable and default to channel release's dbPath
Date: Wed, 11 Feb 2026 20:56:35 +0000
Message-ID: <489532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489532
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS module "command-not-found" was disabled in #416425 because it didn't integrate out-of-the-box with flakes. This PR resolves this issue by pointing `dbPath` to the programs.sqlite in the nixpkgs sources.

Concretely:
- If you use flakes/npins/niv with channel releases: command-not-found will now work out of the box.
- If you use flakes/npins/niv with non channel releases (e.g. github releases): command-not-found will be disabled by default.
- If you use channels: command-not-found will work as previously, but you need to nixos-rebuild after updating the channel to get the script to point to the new programs.sqlite from the new nixpkgs.

## Implementation details

`programs.command-not-found.dbPath` now points to the database in the nixpkgs source (likely in the store). Only if this database exists, `programs.command-not-found.enable` will default to true. This also guarantees that the script uses the programs.sqlite database of the very same nixpkgs used to evaluate the system, providing more coherent results out-of-the-box.

I tested this by copying a `programs.sqlite` to the root of nixpkgs, similar to a release expression. The fish handler for unknown command builds and works correctly.

If this patch is accepted, we would need to revert #438654 which disables command-not-found for a perl-less build.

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
  - [x] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/489532
base-commit: 16b430b0e3a5233df0444f14928af915555308ac
