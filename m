From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: emit a target manifest alongside test binaries
Date: Tue, 19 May 2026 16:33:35 +0000
Message-ID: <521997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521997
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When buildTests = true, the test harnesses written to $out/tests do not
carry their cargo target names: lib-test harnesses get a metadata-hash
suffix (`mycrate-1a2b3c4d5e`), and multi-file integration tests are named
by a path-derived rule that has already changed once (foo_main → foo,
48e5bec36dc3). Test runners, coverage tooling and custom harnesses that
need to map a binary back to its cargo target end up reverse-engineering
lib.sh's naming with bash globs and jq, treating internal helpers like
derived_crate_name as a stable interface.

The mapping is already known at the moment each harness is built. Record
it instead of discarding it: each test-build helper appends a line to
target/test-targets.jsonl, and install-crate.nix assembles those lines
into $out/tests/.target-manifest.json — a JSON array of
{kind, target, bin, src} entries.

The manifest is a dotfile so existing `for f in $out/tests/*` consumers
don't see it; it is only emitted when buildTests is set, so the common
case is unchanged. jq is already a nativeBuildInput.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521997
base-commit: 8f037759f748b15a3aa3b140038a7ccff17989ad
