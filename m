From: "dav354" <dav354@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/moonraker: fix shellcheck warning in start script
Date: Wed, 11 Nov 2026 14:14:11 +0000
Message-ID: <586738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586738
X-GitHub-Login: dav354
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quote the `dirname` substitution to fix SC2046 when strict shell checks are enabled.

## Things done

- [x] Fits [CONTRIBUTING.md] and the NixOS contribution guidelines.
- [x] Follows the [automation/AI policy].
- [x] Reproduced the original generated-script build failure with SC2046.
- [x] Built the corrected generated start script with strict shell checks for both the default configuration directory and the deprecated `configDir` option:
  - [x] x86_64-linux
  - [x] aarch64-linux (via binfmt emulation)
- [x] Checked the changed Nix file with `nixfmt --check` and `git diff --check`.
- [ ] NixOS VM test `nixosTests.moonraker` (not run).

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586738
base-commit: 9adf8c343f0b10f21b8f42bece6eb6ff7a80e58f
