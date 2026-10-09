From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.64.0 -> 2.70.0
Date: Fri, 09 Oct 2026 16:43:30 +0000
Message-ID: <572180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572180
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `zennotes-desktop` to v2.70.0 (this PR first proposed 2.65.0, then 2.66.0 through 2.69.1; none merged before 2.70.0). The diff changes only the version, npm dependency hash, and source hash from nixpkgs' 2.64.0 package; the managed-install substitution and build phases are untouched.

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.70.0 (and v2.69.1 through v2.65.0 before it)

Verification:

- The source hash is the `fetchFromGitHub` tag tarball's: `nix store prefetch-file --unpack https://github.com/ZenNotes/zennotes/archive/refs/tags/v2.70.0.tar.gz`. The same command reproduces this package's current 2.64.0 hash for the v2.64.0 tag.
- The npm dependency hash was computed by `prefetch-npm-deps` in the upstream [Nix update workflow](https://github.com/ZenNotes/zennotes/actions/runs/38626637349); for 2.64.0 that workflow's value equals the one in this package.
- The upstream desktop Nix package [rebuilt on main](https://github.com/ZenNotes/zennotes/actions/runs/38626951598) at `9408dab6`, including package layout, linked-library validation, and the headless smoke-launch step.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572180
base-commit: e869817ca829570f0c7cd728cce9150e0cf091ef
