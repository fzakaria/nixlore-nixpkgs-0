From: "veralvx" <veralvx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] piper-tts: move to python3Packages
Date: Thu, 01 Oct 2026 10:55:36 +0000
Message-ID: <568982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568982
X-GitHub-Login: veralvx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `python3Packages.piper-tts`, so piper can be used from `python3.withPackages`, and turns the top-level `piper-tts` into `toPythonApplication` of it, as the [Python section of the manual](https://nixos.org/manual/nixpkgs/unstable/#topythonapplication-function) recommends for packages that are both.

- `piper-tts: move to python3Packages` moves the existing expression to `pkgs/development/python-modules/piper-tts`. The library propagates only upstream's `install_requires`; extras are `optional-dependencies`, and the top-level `piper-tts` keeps its `with*` arguments and defaults, which now select from them. `meta.license` now matches upstream (GPL-3.0-or-later, plus Apache-2.0 for the g2pW-derived code and MIT for the bundled models) instead of `gpl3Only`. At this commit, `nix derivation show` of the top-level `piper-tts` differs from master only in `name`, `out` and `dist`.
- `wyoming-piper: use python3Packages.piper-tts`: it only imports `piper` as a library, and no longer pulls in torch, lightning and the other default extras of the application. It's included as the library's in-tree dependent, as `pkgs/README.md` recommend.
- `python3Packages.piper-tts: fix monotonic_align install path`: the compiled extension was installed at `piper/train/vits/vits/monotonic_align/`, but upstream imports it from `piper/train/vits/monotonic_align/monotonic_align/`, so training failed with `ModuleNotFoundError`. The application now checks that import when the train extra is enabled.

The commits carry `Assisted-by:` trailers. I drafted this description with Claude (claude.ai, Claude Opus 5.5) and reviewed it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568982
base-commit: 1f290c76fdb2da871e5d78bf806fb304d34c7959
