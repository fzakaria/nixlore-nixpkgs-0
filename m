From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Tue, 14 Apr 2026 19:47:59 +0000
Message-ID: <510072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `buildstream-plugins-community`, a set of community-maintained
plugins for [BuildStream](https://buildstream.build/). Several plugin
submodules (`cargo2`, `git`, `deb`, `httpfetcher`, `pypi`) import
`dulwich`, `tomlkit`, `arpy`, `requests`, or `packaging`
unconditionally, but upstream only declares these as optional
`pyproject.toml` extras rather than hard dependencies; all five are
listed as plain `dependencies` here, since there's no way to know in
advance which plugins a given `bst` invocation will load. The package
is loaded by `bst` at runtime via pluginbase, so it always has
`buildstream` present in its environment when imported; `buildstream`
is removed from the wheel's own declared dependencies with
`pythonRemoveDeps` instead of being propagated, so consumers that
already bundle `buildstream` don't end up with a second copy of its
closure.

The upstream pytest suite is run as
`nixosTests.buildstream-plugins-community` rather than in the plain
derivation's sandboxed check phase, since it needs `buildstream`
present and needs buildbox-casd's real FUSE-based staging
(`/dev/fuse` plus a working mount path), neither of which the Nix
build sandbox provides but a NixOS VM test can via
`programs.fuse.enable`; `toPythonModule` pulls `buildstream` and its
dependencies into a shared Python environment pytest can import from,
since `bst`'s own entry point bakes those site-packages paths into
the script rather than exposing them normally. Tests that reach
`gitlab.com` for real network fetches are deselected, and `pytest` is
given `tests` as an explicit path so that `buildstream`'s
`sourcetests_collection_hook` doesn't pull in the shared repo-kind
tests from `buildstream._testing._sourcetests` — those hit a stray
`PermissionError` from `pytest-datafiles` copying fixtures out of
`buildstream`'s read-only Nix store data (the same upstream bug as
https://github.com/apache/buildstream/issues/2196, fixed instead by
individual deselects in the sibling `buildstream-plugins` package's
PR #510073).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510072
base-commit: 735eb1535c9d816dffa90a2cd357050ff7e025f3
