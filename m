From: "alpblkba" <alpblkba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anki-mac-helper: fix version
Date: Fri, 11 Sep 2026 22:22:14 +0000
Message-ID: <562409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562409
X-GitHub-Login: alpblkba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anki-mac-helper has its own package version, currently 0.1.1, independent of the Anki version.

The package currently inherits both `version` and `src` from Anki. This makes the derivation version 26.08 while the generated wheel metadata reports 0.1.1, causing `pythonMetadataCheckPhase` to fail on Darwin.

Keep inheriting the source from Anki, but set the helper's actual package version explicitly.

Resolves #561508

Tested on aarch64-darwin:
- reproduced the existing 26.08 vs. 0.1.1 metadata mismatch
- `python3Packages.anki-mac-helper` builds successfully after the change
- `anki` builds successfully with `anki-mac-helper==0.1.1`

AI assistance: ChatGPT (GPT-5.6 Sol) was used during debugging and validation of the version mismatch. I reviewed and tested the final change.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in `nixos/tests`.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562409
base-commit: b78744cbd479c6c20319f2cde089c1b5ab108d86
