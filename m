From: "alycda" <alycda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weave: 0.3.6 -> 0.5.4
Date: Tue, 22 Sep 2026 00:46:39 +0000
Message-ID: <565684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565684
X-GitHub-Login: alycda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weave 0.3.6 (2026-06-05) -> 0.5.4 (2026-09-01). The package was added at 0.3.6 in #543667 and has not been bumped since; upstream is two minor versions ahead.

Changelog: https://github.com/ataraxy-labs/weave/releases/tag/v0.5.4
Diff: https://github.com/ataraxy-labs/weave/compare/v0.3.6...v0.5.4

The bump needs one build fix. 0.4 added `crates/weave-driver/tests/public_properties.rs`, which shells out to `git` to construct a conflicted merge and then abort it. There is no `git` in the build sandbox, so the test panics before asserting anything:

```
thread 'aborting_a_conflicted_merge_restores_the_pre_merge_state'
panicked at crates/weave-driver/tests/public_properties.rs:20:10:
failed to run git: Os { code: 2, kind: NotFound, message: "No such file or directory" }
```

`nativeCheckInputs = [ git ]` fixes it, and the test then passes. It is in the same commit as the bump rather than split out because at 0.3.6 no test needs `git`, so on its own it would be dead config.

No `meta` or build-structure changes otherwise; `passthru.updateScript` is unchanged, so `nix-update` keeps working. `weave` is a leaf package — nothing in Nixpkgs depends on it, so the rebuild surface is the package itself.

cc @Malix-Labs (maintainer)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

`nixpkgs-review rev` on aarch64-darwin, confirming the leaf-package claim — one rebuild, no failures:

```
--------- Impacted packages on 'aarch64-darwin' ---------
1 package updated:
weave (0.3.6 → 0.5.4)

--------- Report for 'aarch64-darwin' ---------
1 package built:
weave
```

Binary testing detail, since this package's whole job is merging: all three binaries (`weave`, `weave-driver`, `weave-mcp`) are present, `weave --version` reports 0.5.4, and `weave preview` was exercised on scratch repos where two branches edit two different functions of one file — it auto-resolves what line-based merge would conflict, in Dart and in JSON. The upstream test suite also runs in the build now that `git` is present.

Not built on Linux: I only have aarch64-darwin. The change is platform-agnostic (a check-time dependency and two hashes), but a Linux build would be worth a reviewer's confirmation.

## Disclosure

Per the [automation/AI policy], disclosed separately from the commit: this pull request summary was written by Claude Code (Claude Opus 5, `claude-opus-5`), and the commit carries an `Assisted-by:` trailer for the same. The change itself — the version bump, the two hashes, and the `nativeCheckInputs` addition — was produced with that tooling and reviewed by me before submission; the failing-test diagnosis above was reproduced from an actual build failure, not inferred, and the passing build was verified in-tree at `nix build .#weave`.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565684
base-commit: 3c709b5b29cf5a8623067c6c51bf6d9b676887dc
