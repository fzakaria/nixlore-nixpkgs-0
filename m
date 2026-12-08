From: "lair001" <lair001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] apgr: init at 0.13.1
Date: Tue, 08 Dec 2026 22:44:36 +0000
Message-ID: <599612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599612
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [`apgr`](https://github.com/Knowledge-Forge-AI/agentic-praxis-grimoire) 0.13.1, the Agentic Praxis Grimoire command-line tool. It's a single Go binary that lists and resolves an embedded corpus of agent skills, analyzes source trees for complexity hotspots, records and verifies Git and operational reports, and captures and validates environment snapshots.

- Built from the `v0.13.1` tag with `buildGoModule`. The module has no dependencies, so `vendorHash = null`. It's built with `CGO_ENABLED=0` and upstream's two `-X` stamps: `Version`, and `CorpusFingerprint`, the SHA-256 of the embedded skill metadata. `apgr build-info` reports `corpus_fingerprint_verified: true`.
- Uses nixpkgs' default Go. Upstream's own release builder insists on exactly Go 1.26.9; the module's floor is Go 1.25.
- Upstream's full Go test suite runs in `checkPhase` with no tests skipped. The check phase runs the whole module rather than only `cmd/apgr`, builds the tests unstamped as upstream's own `go test ./...` does, and lets three tests that build scratch consumer modules run without `-mod=vendor`. Python is available for upstream's parity tests. Fixture subjects with their own `go.mod` are excluded, matching upstream's `go test ./...` scope.
- `git` is appended to the wrapper's `PATH` for report generation, so a `git` already on your `PATH` takes precedence.
- `passthru.tests.smoke` covers:
  - `--version` and `build-info`;
  - `skills list` in text and JSON;
  - `analyze hotspots` on a scratch repository;
  - `report show` on a real commit, with `PATH` emptied to prove the wrapped `git` is used, then `report verify`.
- This packages only the Go CLI. Upstream's separate Python dispatcher runtime (`agent-phase-*` and the agent profiles) isn't included.
- Also adds `lair001` to `maintainers/maintainer-list.nix`. #564975 and #599602 carry the identical commit, so whichever merges first is the only one that adds the entry.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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

Both Linux systems were built natively on GitHub-hosted runners with `sandbox = true` ([run 48179158080](https://github.com/Knowledge-Forge-AI/theme-forge-packages/actions/runs/48179158080)). aarch64-darwin was built locally.

## Automation disclosure

This PR was prepared with LLM assistance, recorded in each commit's `Assisted-by:` trailers. I reviewed the changes and the build/test results and take responsibility for the contribution.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/599612
base-commit: 75f9d86dcf058b590ffbb52a2b68a92769e1d17e
