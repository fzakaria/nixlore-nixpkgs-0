From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.himari: unbreak
Date: Fri, 13 Nov 2026 04:53:32 +0000
Message-ID: <587511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587511
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`himari` has been marked broken since 2026-01.
On `haskell-updates` it is at 1.1.6.1, which restricts its test dependency to `sydtest <0.28`, while the package set has `sydtest` 0.31.0.0, so configure fails:

    Encountered missing or private dependencies:
        sydtest >=0.18.0.0 && <0.28

The code itself is fine with GHC 9.12.
With the bound ignored, it builds and its test suite passes (96 passed, 0 failed).

This PR removes `himari` from `broken.yaml` and adds a `doJailbreak` override.
The override can be dropped once himari 1.1.6.2 reaches the package set, because it removes the upper bound: https://github.com/ncaq/himari/commit/594b2537ca0d90eeb8dba8ab7122276f723b628f

`hackage-packages.nix` was regenerated with `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast`.
Nothing in Nixpkgs depends on `himari`, so `transitive-broken.yaml` is unaffected.

I am the upstream author of `himari`.
#587499 (targeting `master`) adds me as its maintainer.
That PR touches the same entry in `hackage-packages.nix`, so the next merge of `master` into `haskell-updates` will need a regeneration there.

LLM disclosure: I used Claude Code (claude-fable-5-2) to investigate, to make the edits, to run the checks below, and to draft the commit message and this description.
I reviewed all of it before submitting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`example-anomaly-monitor` runs to completion and exits 0)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (`nixpkgs-review rev HEAD --branch haskell-updates` on the commit before opening the PR: `haskellPackages.himari` and `haskell.package-list` built on x86_64-linux)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587511
base-commit: 64f005022a6217f806a663044fa1ac8ae1df7406
