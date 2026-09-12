From: "cabbagehao" <cabbagehao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] livefaceswap: init at 0.2.7
Date: Sat, 12 Sep 2026 13:53:22 +0000
Message-ID: <562601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562601
X-GitHub-Login: cabbagehao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds LiveFaceSwap Desktop 0.2.7, a proprietary real-time AI face-swap application and virtual camera for Apple Silicon macOS.

The package downloads the official signed and Apple-notarized Nixpkgs distribution DMG from the LiveFaceSwapAI GitHub organization, installs the application bundle under `$out/Applications`, and exposes the main executable as `livefaceswap`.

Upstream release: https://github.com/LiveFaceSwapAI/livefaceswap/releases/tag/v0.2.7

Validation completed:

- Parsed the package expression and strictly evaluated `livefaceswap.meta` for `aarch64-darwin`.
- Ran `nixpkgs-vet` 0.3.4 against the current base; it passed with no findings.
- Verified the exact release candidate's Developer ID signature, Gatekeeper assessment, and stapled Apple notarization ticket.
- Installed the exact candidate on Apple Silicon macOS and completed the application's camera-extension checks and a paid real face-swap start/stream/stop session.
- Re-downloaded the public DMG anonymously and verified its byte size and SHA-256.

The Nix derivation itself has not yet been built on a Nix-enabled Darwin host. This PR is intentionally a draft until that build and responsible human review of the final diff are complete.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

This code and pull request summary were prepared with assistance from OpenAI Codex (GPT-5). Each assisted commit includes the required `Assisted-by` trailer. The submitter remains responsible for the contribution; final human review is still pending, so the pull request remains a draft.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/562601
base-commit: e5fdb7e586eb743c4e36c8846910c8fd0b5c8290
