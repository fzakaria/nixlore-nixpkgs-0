From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.57.0 -> 2.60.0
Date: Tue, 29 Sep 2026 17:31:55 +0000
Message-ID: <568334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568334
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `zennotes-desktop` to v2.60.0. This replaces the earlier 2.58.0 and 2.59.0 bumps on this branch with a single commit on current master; the final diff changes only the version, npm dependency hash, and source hash from nixpkgs' 2.57.0 package.

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.60.0

Verification:

- The source and npm fixed-output hashes were computed by `nix-prefetch-github` and `prefetch-npm-deps` in the upstream [Nix update workflow](https://github.com/ZenNotes/zennotes/actions/runs/36896053113).
- That workflow built the upstream desktop Nix package on x86_64-linux. The [main-branch rebuild](https://github.com/ZenNotes/zennotes/actions/runs/36896433936) passed at `77ce3667`, including package layout, linked-library validation, and the headless smoke-launch step.
- Only `version`, `npmDepsHash`, and source `hash` change. Build phases and the upstream Electron pin are retained.
- The exact nixpkgs source derivation was not built locally because Nix is unavailable on the release host. This PR relies on nixpkgs CI for that final source build; upstream CI packages the released desktop binary.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568334
base-commit: 5529350f109e163d0c356f5bf92c574f5baf5a1f
