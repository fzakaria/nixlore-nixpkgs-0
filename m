From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: drop bundled Windows executables from node_modules
Date: Wed, 05 Aug 2026 11:32:20 +0000
Message-ID: <549498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549498
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node_modules fixed-output derivation runs `"bun install --os=*"`, so it fetches every platform variant of each dependency, including Windows executables such as 7zip-bin's 7za.exe, esbuild.exe, turbo.exe, and tsgo.exe. opencode targets only Linux and Darwin (`meta.platforms`), so these files are never executed.

Deleting them keeps the output reproducible on hosts whose security endpoint agents scan the store. On managed macOS, the bundled `7za.exe` is quarantined for a known vulnerability and the scanner intermittently blocks reading the `.exe` files during the install phase copy, which produces nondeterministic fixed-output hash mismatches. Removing the executables is host independent, so the derivation keeps its single outputHash.

Restricting `--os` cannot replace this: `7zip-bin` declares no `os` field and ships `win/`, `mac/`, and `linux/` in one tarball, so bun always unpacks its `7za.exe` regardless of `--os`.

Fix https://github.com/NixOS/nixpkgs/issues/549496.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549498
base-commit: 1bcadaa403e077199d483f473b8fe11a0da32561
