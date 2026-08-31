From: "adithayyil" <adithayyil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] machine0: init at 1.0.164
Date: Mon, 31 Aug 2026 19:15:09 +0000
Message-ID: <558507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558507
X-GitHub-Login: adithayyil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[machine0](https://machine0.io) is a CLI for creating, provisioning, and snapshotting persistent cloud VMs, with NixOS flake provisioning (`machine0 provision <vm> <flake-ref>`).

Notes:
- upstream ships no license, `license` is absent from the published `package.json` and there is no LICENSE file in the tarball. Same handling as `graphite-cli`.
- the published tarball has zero dependencies; a single prebundled ESM file (`dist/cli.bundle.mjs`) plus the entrypoint that loads it. There is nothing for npm to install and no lockfile to vendor, so this is `stdenvNoCC.mkDerivation` + a `nodejs` wrapper.
- The wrapper puts `openssh` on `PATH` (`machine0 ssh`, and `ssh-keygen` for key management) and `xdg-utils` on Linux (opens the browser on `login`).
- `passthru.updateScript` bumps via `npm view @machine0/cli version` + `nix-update`; `nix-update` alone can't discover npm registry versions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/558507
base-commit: fbe5a0a088a45c39b47e6908518277c76b7f3187
