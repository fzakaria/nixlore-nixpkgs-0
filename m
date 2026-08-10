From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] beeper: 4.3.0 -> 4.3.20, harden update disabling
Date: Mon, 10 Aug 2026 00:22:08 +0000
Message-ID: <550954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550954
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Beeper from 4.3.0 to 4.3.20.

Beeper only honors `auto_update_disabled` for scheduled checks. Manual checks bypass it, so nixpkgs previously patched electron-updater's low-level download method. This blocks updates at Beeper's own `checkForUpdates()` entry point and makes both minified-source rewrites fail if upstream changes.

The old About-page CSS selector no longer matches Beeper's current UI, and Beeper does not consume the `--no-update` argument, so both ineffective workarounds are removed.

This follows up on #401086.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

The aarch64 AppImage was independently extracted, patched, and wrapped using x86_64 build tools. It was not executed on aarch64 hardware. Both architecture-specific outputs contain exactly one forced `auto_update_disabled` setting and one guarded `checkForUpdates()` entry point.

AI disclosure: The implementation and this pull request summary were drafted with OpenAI Codex (GPT-5.6 Sol) and manually reviewed by @zh4ngx before submission.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550954
base-commit: 5cdd538691377e0becea7dcfb25c11b0ef6aa334
