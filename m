From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gale: fix build with system deps; add gegnep as maintainer
Date: Mon, 09 Nov 2026 03:43:08 +0000
Message-ID: <585251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585251
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `cargoSetupHook` now exports `AWS_LC_SYS_USE_SYSTEM=1` (and unbundles other `-sys` crates), gale fails to build:

- `aws-lc-sys`: `AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found`
- after adding `aws-lc`, linking fails with `cannot find -lsqlite3` from `libsqlite3-sys`

Adds `aws-lc` and `sqlite` to `buildInputs`, matching the other fixes for this change (#584919, #585019, #585227).

The green builds on #583474 (1.23.2 -> 1.23.3) predate the hook change, so the bump will need this too.

I've also added myself as a maintainer, I use the program ~daily and frequently catch unstable breakages via my automated bumps, happy to keep contributing!

cc @TomaSajt @notohh

AI disclosure: claude-opus-5.5 caught the breakage after a failed automated build of my flake, and helped draft portions of this PR body and commit messages, everything else was done and reviewed myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ]x Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Result of `nixpkgs-review rev HEAD~1` on x86_64-linux:

> 1 package built:
> - gale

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
GitHub: https://github.com/NixOS/nixpkgs/pull/585251
base-commit: 97f8c222bba946acb29083e73af7c715b86be126
