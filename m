From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.83.0 -> 2.88.0
Date: Mon, 09 Nov 2026 17:47:17 +0000
Message-ID: <585604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585604
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `zennotes-desktop` from 2.83.0 to 2.88.0 (2.84.0 through 2.87.0 were never merged here; this PR carries all five). The diff changes only the version, npm dependency hash, and source hash; the managed-install substitution and build phases are untouched.

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.88.0

Verification:

- The source hash is the `fetchFromGitHub` tag tarball's: `nix store prefetch-file --unpack https://github.com/ZenNotes/zennotes/archive/refs/tags/v2.88.0.tar.gz`. The same command reproduces the v2.83.0 tag's hash that is on master.
- The npm dependency hash was computed by `prefetch-npm-deps` in the upstream [Nix update workflow](https://github.com/ZenNotes/zennotes/actions/runs/44569113040).
- The upstream desktop Nix package [rebuilt on main](https://github.com/ZenNotes/zennotes/actions/runs/44573422004) at `0732c2a0`, including package layout, linked-library validation, and the headless smoke-launch step.
- The exact nixpkgs derivation was not built locally. This PR relies on nixpkgs CI for that final source build.

- Built on platform (exact nixpkgs derivation):
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and core functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`).
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other contributing docs.
- [x] Upstream desktop package build-verified on x86_64-linux.

[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585604
base-commit: 38f093c8efc5e9abe7118dae4fd33c72236a0e0f
