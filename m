From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Sat, 12 Sep 2026 12:36:34 +0000
Message-ID: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Rauthy from 0.36.2 to the [0.37.1 release](https://github.com/sebadob/rauthy/releases/tag/v0.37.1), replacing the older password-reset snapshot. The release includes the password-reset/passkey fixes and newer security fixes documented in its release notes.

- Pins release source `ce35a70fbc43203b1a6910d3db30389228825f46` and verified source, npm and Cargo hashes.
- Matches upstream's `wasm-bindgen` 0.2.129 dependency.
- Removes the release-mode serialization workaround now fixed upstream.
- Prepares the required embedded FIDO metadata dataset using upstream's debug-mode `fido-mds-prep` tool and hash-pinned FIDO Alliance blob 290 through its offline file-input path.

**Package qualification passed at `43f4b34b41505a65ee09cafc5c813ccc5c2cdf07`.** [Run 37810486054](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37810486054) built Rauthy on x86_64-linux, aarch64-linux and aarch64-darwin. Every supported-system report has `built=["rauthy"]`, `failed=[]` and a fetch command for outputs published to the dedicated `nixpkgs-review-gha` cache. The exact qualified synthetic merge is `9da96542cd4e3fc694c84efa1c6ce9571d769f05` against master `8c2e162be3a3be26217c08e55017a647d5ffbf5d`.

The draft is now ready for review. Native lint, evaluation, commit and manual-file-edit checks pass. [Full-candidate Codex review](https://github.com/NixOS/nixpkgs/pull/562580#issuecomment-6064614803) and maintainer approval remain pending. [Run 37842958543](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37842958543) also built all three supported systems and published cache outputs, but reused the same frozen synthetic merge against `8c2e162be3a3be26217c08e55017a647d5ffbf5d`. It does not establish qualification of newer master. Its only failed job encountered a GitHub internal GraphQL error while posting the result; that job is being retried. [Run 37864646075](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37864646075) now builds the SHA-256-verified package file from this exact candidate with the exact current-target package set at `9a32621949da0bca6e842f17b49fd34cfc31a428` on all three supported systems. Actual results are pending; full native review, maintainer approval and final live-target checks remain required.

Intel macOS selected no rebuilds and is not a successful package-build claim: Nixpkgs master has [dropped x86_64-darwin support for 26.11](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2611.section.md#x86_64-darwin-2611).

The predecessor [run 37779469405](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37779469405) failed on the missing release-build FIDO dataset. The current commit repairs that prerequisite; a green workflow alone was not treated as acceptance. The [historical manual-file-edit review](https://github.com/NixOS/nixpkgs/pull/562580#pullrequestreview-5186429942) concerned a removed `maintainers/github-teams.json` change. The current diff changes only the Rauthy package; native reconsideration of that old review is still pending.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

Prepared with OpenCode (OpenAI GPT-6.1 Sol); implementation commits include an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/562580
base-commit: f92745e493f4afca22f88e20cfabc735b59a329b
