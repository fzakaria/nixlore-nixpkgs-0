From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildstream-plugins: run the test suite as a NixOS VM test
Date: Sun, 27 Sep 2026 23:35:59 +0000
Message-ID: <567698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567698
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #510073 (this branch is rebased on top of `shymega/tweak-bst-plugins-python`), so the diff below will include that PR's `finalAttrs`/`meta.changelog` commit until it merges; once it does, this PR's diff will shrink to just the commit below.

`buildstream-plugins`' pytest suite needs `buildstream` present at test time, and its tests exercise real FUSE-backed staging via `buildbox-casd`. The Nix build sandbox can't provide `/dev/fuse` or a working `fusermount3`, so running the suite as a `nativeCheckInputs`-based derivation check has to force the hardlink/copy stager and skip everything that depends on real FUSE behaviour.

This PR instead runs the suite as a NixOS VM test (`nixosTests.buildstream-plugins`, wired up as `passthru.tests.pytest`), with `programs.fuse.enable = true` on the test node, so `buildbox-casd` gets to exercise its real FUSE-based staging path — a different, complementary way of running these tests to what #510073 does.

> [!NOTE]
> This was produced with the assistance of an LLM (Claude Code, model claude-sonnet-5), reviewed and taken responsibility for by me. See the `Assisted-by` trailer on the commit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567698
base-commit: c2c79a568440160f7903be39d323f6281b0faffc
