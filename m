From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openrig: init at 0.7.16
Date: Tue, 17 Nov 2026 15:20:34 +0000
Message-ID: <589554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589554
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds `openrig` 0.7.16, packaged from the published `@openrig/cli` npm tarball.

- Uses `nodejs_24` (upstream requires Node >=22; built with the current Node 24 line).
- Enables `__structuredAttrs`.
- Vendors a generated `package-lock.json` because the npm tarball does not ship one.
- Wraps `rig`/`openrig-tui` with the runtime tools used by the CLI (`tmux`, `git`, `openssh`, `rsync`, `lsof`, `coreutils`, and `procps` on Linux).
- Adds a `versionCheckHook` install check for `rig --version`.
- Adds an update script that can regenerate the lockfile.

Upstream context: https://github.com/mvschwarz/openrig/issues/1089 — OpenRig welcomes a community-maintained package, with npm remaining the default install path.

AI assistance disclosure: prepared with Devin (SWE-2 Flash Medium); commits include the required `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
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

Local verification: `nix-instantiate --eval -E 'with import ./. {}; openrig.version'`, `nix-build -A openrig`, `./result/bin/rig --version` (`0.7.16 (d77a657e)`), and `./result/bin/rig --help`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/589554
base-commit: a92ec2f399b2bf35c1a3236bfe276e517053fd25
