From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cutter: 2.4.1 -> 2.5.0
Date: Sat, 18 Jul 2026 16:45:07 +0000
Message-ID: <543269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543269
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update of cutter, rizin, and plugins (the updates are coupled)

- rizin: 0.8.2 -> 0.9.1
- rizinPlugins.jsdec: 0.8.0 -> 0.9.0
- cutterPlugins.rz-ghidra: 0.8.0 -> 0.9.0 (now requires zlib for the Ghidra decompiler)
- cutter: 2.4.1 -> 2.5.0 (removed fix-shiboken6-type-index-case.patch, included upstream since rizinorg/cutter@07fea9c)

Cutter 2.5.0 pins rizin 0.9.1 as its bundled submodule and the plugins follow rizin's minor version.

Testing:
- `rizin -A -c 'pdg @ main'` and `pdd` via `rizin.withPlugins`, both Ghidra and jsdec decompilers work
- Cutter opens and analyzes binaries, "about" says 2.5.0 and rizin 0.9.1. Also checked that the Ghidra decompiler widget works via cutter.withPlugins

Resolves #542574

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543269
base-commit: 02ece5d5558c5290318c6e5df74259e42dfdb1e0
