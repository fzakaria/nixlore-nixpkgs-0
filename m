From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphite2: use build Python for fonttools
Date: Sat, 03 Oct 2026 02:15:35 +0000
Message-ID: <569642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569642
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`graphite2` currently uses `python3.withPackages` in `nativeBuildInputs`.
When cross-compiling, this selects Python for the target platform even though
FontTools is executed on the build platform.

This causes static builds to use an unusable target Python environment and also
pulls a large target Python closure into regular cross builds. Select
`buildPackages.python3` explicitly so FontTools is built for and runs on the
build platform.

Related to #305858.

Automation disclosure: This change and pull request description were prepared
with TraeCode (GPT-5).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux — cross-built for aarch64; not executed on aarch64 hardware
  - [ ] aarch64-darwin — evaluated only
- Tested, as applicable:
  - [x] Package tests at `passthru.tests`.
- [x] Ran `nixpkgs-review` on this PR. The native derivation is unchanged, so
      no impacted x86_64-linux packages were reported.
- [x] Tested basic functionality of `gr2fonttest` on x86_64-linux. The
      aarch64 outputs were cross-built and were not executed.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, and applicable package guidance.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569642
base-commit: 86b713c6f31378300e43d6e07455f1a5dcd43ed1
