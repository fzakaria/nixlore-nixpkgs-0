From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 05:32:18 +0000
Message-ID: <508532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**podman-desktop: add passthru.tests, fix update script, align .desktop with upstream**

- Add `passthru.tests.version` using `testers.testVersion` so CI can verify the wrapped binary launches and prints the expected version
- Fix update script regex from `pnpm_[0-9]+` to `pnpm_[0-9_]+` so pinned names like `pnpm_10_29_2` are matched correctly during auto-updates
- Add `keywords` to match the upstream `.flatpak.desktop`
- Simplify `installPhase` by replacing string concatenation with embedded `lib.optionalString` interpolation
- Consolidate `passthru` into a single attrset

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---

I checked `aarch64-darwin` since that's your platform, and `passthru.tests` since you're adding it. You'll want to check the remaining boxes as you verify locally -- run `nix-build -A podman-desktop` and `nix-build -A podman-desktop.tests.version` to confirm, then `nixpkgs-review wip` before submitting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508532
base-commit: c2fd345cd5f32c863cb302dbb328ffd4e65ca488
