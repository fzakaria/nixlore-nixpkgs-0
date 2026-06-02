From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fcast-client: 0.1.0-unstable-2024-05-23 -> 0.1.0-unstable-2026-06-02
Date: Tue, 02 Jun 2026 09:02:09 +0000
Message-ID: <527060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527060
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Current qualification

Candidate: `e96405abcd2a3bdc0691fa0bb0723eb187e0932f`. Native [CI run 37857613612](https://github.com/NixOS/nixpkgs/actions/runs/37857613612) passed lint, formatting, parsing, nixpkgs-vet and evaluation. The CI-baseline refresh and subject correction preserve the complete package/Cargo.lock patch.

Hosted [review run 37858188301](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37858188301) completed successfully on x86_64-linux, aarch64-linux and aarch64-darwin. Each report selects and builds `fcast-client`, with empty failed/broken/nonexistent lists. All per-system and final-report provider SHA-256 digests were verified. The actual worker logs confirm the exact integration checkout and output uploads; anonymous narinfo readback confirms coverage in `nixpkgs-review-gha`. Cache download commands are in the posted report. Each check phase ran **zero upstream tests**; runtime behavior remains unverified by this continuation.

The package reports qualify integration `b54260c214c17e2b6f3b8f1963ce1d93c4bde8bf` against `master` at `bdfebd6fe9ee6094726b312144d32725f2d780c6`. Full-candidate Codex review, accountable maintainer/assistance-disclosure review and final target reconciliation remain outstanding. Earlier receipts below are historical.

Updates `fcast-client` `0.1.0-unstable-2024-05-23` -> `0.1.0-unstable-2026-06-02`.

Notably this brings upstream's new mDNS receiver discovery to the terminal client:
`fcast scan` lists receivers on the LAN, and `--name <receiver>` casts to one by its
advertised name instead of `-H <ip>` (futo-org/fcast#96).

### Notes

- Upstream moved the client from `clients/terminal` to `senders/terminal`, now a member
  of the FCast Cargo workspace, so it builds via `buildAndTestSubdir`.
- The workspace's other members (GUI senders, receivers) depend on git crates (`slint`,
  `gst-plugins-rs`) that this CLI never uses and that don't vendor cleanly. `postPatch`
  trims the workspace to the client's dependency closure, and the build resolves against
  a small, git-free `Cargo.lock` committed alongside the package.

### Historical validation

At previous head `2661a6cb42c157ec846f411246f3e328929beefc`, native ofborg built `fcast-client` successfully on [x86_64-linux](https://logs.ofborg.org/logfile/nixos/nixpkgs.527060/3cdfba58-494b-457e-968f-bbe77962502a) and [aarch64-linux](https://logs.ofborg.org/logfile/nixos/nixpkgs.527060/ff6c766b-4996-4f88-8864-dfd26581e5fe). The attempt metadata names this exact head; both logs show build, check, install and fixup phases completing. The check phases ran **zero tests**, and `fcast-client.passthru.tests` was skipped because that attribute is absent. No behavioral or passthru-test acceptance is claimed.

[Hosted nixpkgs-review run 37753329340](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37753329340) failed without a report. Linux jobs received runner shutdown; Darwin full local discovery encountered an unrelated missing `libtensorflow` attribute. Current Nixpkgs has retired x86_64-darwin. That failed run is superseded for supported-system package qualification by the successful current-head report above. Full-candidate code review, accountable maintainer/disclosure review and final target reconciliation remain outstanding.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran current-head `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/` (current refresh; the original author’s historical claim remains in the PR history).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

> **Disclosure:** earlier description revisions used OpenCode/MiMo assistance. Current maintenance and text use OpenCode (GPT-6.1 Sol). Current build/review checkboxes are backed by the complete current-head hosted qualification above; earlier native ofborg receipts are historical. The original package commit `2661a6cb42c157ec846f411246f3e328929beefc` currently has no `Assisted-by:` trailer. The signed refresh commit includes `Assisted-by: OpenCode (GPT-6.1 Sol)`; original assistance and final inclusion metadata still require accountable operator/maintainer reconciliation and human review. The automation/AI-policy item remains unchecked.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

CC: @yusufraji

Current qualification/disclosure update assisted by OpenCode (GPT-6.1 Sol).

Current-target platform reference: [Nixpkgs `e7439b6`, `pkgs/top-level/default.nix`](https://github.com/NixOS/nixpkgs/blob/e7439b6b14ad3cc35d05608ebca9bce01a25f5f8/pkgs/top-level/default.nix#L82) explicitly drops x86_64-darwin support.

Qualification follow-up assisted by OpenCode (GPT-6.1 Sol).

Current native-build evidence and text update assisted by OpenCode (GPT-6.1 Sol).

Final supported-system qualification update assisted by OpenCode (GPT-6.1 Sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527060
base-commit: bdfebd6fe9ee6094726b312144d32725f2d780c6
