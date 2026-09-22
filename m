From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-26.05] perses: 0.53.1 -> 0.54.0
Date: Tue, 22 Sep 2026 01:33:53 +0000
Message-ID: <565694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565694
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #552704 to `release-26.05`.

Fixes #564873 for stable. `release-26.05` currently ships perses 0.53.1, which is affected by three authorization/isolation vulnerabilities. All of them are fixed upstream in 0.54.0 (fixed in 0.54.0-beta.3 and 0.54.0-rc.0 respectively); master has been on 0.54.0 since #552704.

- CVE-2026-63458 / [GHSA-cjgj-2fwf-4c2w](https://github.com/perses/perses/security/advisories/GHSA-cjgj-2fwf-4c2w): project query parameter authorization bypass exposes cross-project resources
- CVE-2026-63445 / [GHSA-vr5f-w35q-98jp](https://github.com/perses/perses/security/advisories/GHSA-vr5f-w35q-98jp): unvalidated project parameter enables filesystem path traversal (file-system database)
- CVE-2026-63199 / [GHSA-4227-9989-jrhx](https://github.com/perses/perses/security/advisories/GHSA-4227-9989-jrhx): missing authorization in datasource proxy allows cross-scope secret disclosure

Upstream changelog: https://github.com/perses/perses/releases/tag/v0.54.0

Both commits of #552704 are cherry-picked unchanged (`-x`); the resulting `package.nix` and `plugins.nix` are byte-identical to master. There is no newer 0.54.x release upstream, and 0.55 only exists as beta, so 0.54.0 is the minimal version containing the fixes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (`nixosTests.perses` passes on x86_64-linux; could not be run on aarch64-linux for lack of a KVM-capable aarch64 builder.)
  - [x] [Package tests] at `passthru.tests`.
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565694
base-commit: 03f521fdb60639cd128b74ddeca84abe471691cb
