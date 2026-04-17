From: "micha4w" <micha4w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/systemd-boot: Add rememberLastChoice option.
Date: Fri, 17 Apr 2026 19:03:57 +0000
Message-ID: <510984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510984
X-GitHub-Login: micha4w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR continue the one of noah-thor (#286672) that was closed.

## Original PR (commit b4e57da6410b8d5978199afc34549a2c11e970fe)

The systemd-boot configuration lacks the ability to remember the last used choice. This feature is included with systemd-boot via the `default @saved` option, which saves the last choice into an EFI variable. Having this option is useful for when users have mutliple OSes installed on a single machine but the boot loader is managed by nix-os.

### Description of changes
This adds the ability to enable the systemd-boot flag to remember last selected entry. The change requires changes to the both the configuration and the python script that generates the /boot/loader/loader.conf file.

## Additional changes (commit 2425f96e292745c1455861e452a0a50d406da7d5)
From https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-2716290927: added a new entry which is shown at the top and is equal to the default generation.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/510984
base-commit: 3b061b6145b1a48ef0dd92708c0a15078ec9cb3b
