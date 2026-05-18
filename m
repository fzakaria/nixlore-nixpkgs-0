From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] copr-cli: init at 2.5
Date: Mon, 18 May 2026 16:09:41 +0000
Message-ID: <521630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521630
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Current repair and qualification

Current signed candidate `a51bd51620d62399071133707bb6d6473d807bfa` includes two source-verified repairs:

- Koji's installed library files require both LGPL-2.1-only and GPL-2.0-or-later metadata. The earlier CLI review's GPL claim about `cli/koji` was incorrect; `koji/arch.py` and `koji/rpmdiff.py` confirm the GPL component.
- Supply `wget` as a PATH fallback for `download-build`, add Koji's RPM Python binding and import checks for `koji.arch`/`koji.rpmdiff`, and remove server-only `koji-sweep-db` because its required `kojihub` modules are absent from the pinned PyPI distribution.

Scoped treefmt, Nix parsing, signed normal publication/readback and [native Nixpkgs checks](https://github.com/NixOS/nixpkgs/actions/runs/37898003948) passed. A full successor Codex CLI comparison against `06253f9a5460148b720b1e60a27114736efef43a` completed without actionable findings (actual model `gpt-5.6-sol`); this is separate from the unanswered native GitHub review.

[Hosted qualification 37898302545](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37898302545) **passed on exact repaired head `a51bd51620d62399071133707bb6d6473d807bfa`** for x86_64-linux, aarch64-linux and aarch64-darwin. Each system built all **ten expected Copr/Koji package and dist outputs**, with empty failed/broken/nonexistent lists. Actual worker logs ran both Python 3.13 and 3.14 import checks for `koji`, `koji.arch` and `koji.rpmdiff`, proving the RPM binding loads. Copr CLI's output references include the wget runtime fallback. All per-system/final artifacts match provider SHA-256 digests; successful cache publication and exact anonymous narinfo readback cover all thirty reported outputs. Changed-package discovery and explicit additions remained enabled. Actual checkout logs and the synthetic merge's verified parents bind integration `b35f8424b27594ddc191a2d3ba140c11ba9e1c12` to target `06253f9a5460148b720b1e60a27114736efef43a` and this head; the reported PR base is distinct from that actual checkout target. This is recorded package/import/cache qualification; upstream unit suites, manual network/service execution and NAR restore integrity are not claimed.

Native full-candidate Codex completion, accountable human/assistance review, final live-target reconciliation and protected WRITE merge-queue action remain outstanding.

## Previous-head qualification

[Review run 37859755904](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37859755904) completed successfully for candidate `f6e58118b26695834c4bb8704c4419f4366255cd` on x86_64-linux, aarch64-linux and aarch64-darwin. Every system built all ten expected Copr/Koji package and dist outputs; failed, broken and nonexistent lists are empty. Per-system and aggregate artifacts match their provider SHA-256 digests. Actual worker checkout logs bind integration `60c3886c7a12d921f6888b53202a894a06e357fc` to `master` at `2e00ca3dd3d523331874263babf59a385b971d58`. Successful cache-push steps and exact anonymous narinfo readback verify all reported outputs in `nixpkgs-review-gha`. Changed-package discovery and explicit package additions remained enabled.

Complete Git target-drift inspection through `9a32621949da0bca6e842f17b49fd34cfc31a428` found no changes to the candidate package paths; shared license/Python registry edits only add unrelated entries. This is bounded source-drift evidence, not final merge acceptance. Earlier receipts below retain their original targets. Full-candidate Codex review, accountable maintainer/assistance-disclosure review and final live-target/native-gate reconciliation remain outstanding.

Add `copr-cli`, the command-line client for Fedora Copr, together with the Python `copr` client library and `koji` dependency needed by the CLI.

Update vs. previous push: address `Lint / nixpkgs-vet` (NPV-166) by enabling `__structuredAttrs = true;` on the new package, as required for new entries under `pkgs/by-name/`.

Historical author validation (not rerun locally in this maintenance pass):

- `nix build -f . copr-cli --no-link`
- `nix build -f . python3Packages.copr --no-link`
- `nix build -f . python3Packages.koji --no-link`
- `$(nix-build -A copr-cli --no-out-link)/bin/copr-cli --version` → `copr version 2.5`
- `nix eval --impure --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.copr-cli.updateScript'`
- `nix-shell maintainers/scripts/update.nix --argstr package copr-cli --argstr skip-prompt true`

The previous [hosted run 36113627896](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113627896) names `5938f53d05dfd1d1e7c511e26375185c5153c58c` and reports ten packages built on x86_64-linux, aarch64-linux, and aarch64-darwin, with zero failures. Its x86_64-darwin job selected no rebuilds, so it does not establish an x86_64-darwin build. The artifacts were verified, but this report predates removal of the unrelated `.cargo/config.toml`.

## Earlier hosted validation

[Run 37767688418](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37767688418) completed at current head `f6e58118b26695834c4bb8704c4419f4366255cd`, integrated with target `843352c09cb93c0847ace9e1eb80091813ea916a` as `e78c7e82da82b1863bec3605f0e99fa604ecaf76`. Downloaded report artifacts match the provider SHA-256 digests. All ten expected Copr/Koji outputs built on **x86_64-linux, aarch64-linux and aarch64-darwin**, with empty failed, broken and nonexistent package lists. The report includes cache download commands and job logs confirm publication. The exact-head upstream nixpkgs-vet check passes.

Current Nixpkgs has retired x86_64-darwin. The preceding four-platform run failed on that retirement, runner shutdown and unrelated Darwin package discovery; it is not acceptance evidence.

Full-candidate code review and accountable maintainer review remain outstanding. Final merge qualification must reconcile subsequent source/target movement and native protection.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

> **Disclosure:** earlier description revisions disclosed OpenCode/MiMo assistance. Current repairs and text use OpenCode (GPT-6.1 Sol), with diagnostic Codex CLI reviews using the actual model gpt-5.6-sol. The new signed repair commits carry both accurate assistance trailers. Historical commit disclosure and accountable human review remain to be reconciled before merge; the automation/AI-policy checkbox remains unchecked.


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

Current-target platform reference: [Nixpkgs `e7439b6`, `pkgs/top-level/default.nix`](https://github.com/NixOS/nixpkgs/blob/e7439b6b14ad3cc35d05608ebca9bce01a25f5f8/pkgs/top-level/default.nix#L82) explicitly drops x86_64-darwin support.

Qualification follow-up assisted by OpenCode (GPT-6.1 Sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521630
base-commit: d5d1e923880db047f0fbbcffe4c15c7b487196aa
