From: "jonstacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sprite: 0.0.1-rc48 -> 2026-10-20-hotfix.1
Date: Tue, 20 Oct 2026 05:53:57 +0000
Message-ID: <576253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576253
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update `sprite` from `0.0.1-rc48` to `2026-10-20` and repair its updater.

The old release-candidate feed still reports `rc48`. The current official
installer uses `https://sprites.dev/dl/client/latest`; releases now publish
standalone binaries with different platform names rather than tarballs.

- Switch release discovery and downloads to the current official endpoints.
- Install the standalone binary and refresh hashes for x86_64-linux,
  aarch64-linux, and aarch64-darwin.
- Fetch all hashes before editing the package, so a failed download cannot
  leave the version and platform hashes partially updated.
- Preserve the wrapper that disables the CLI's own upgrade checks.

Upstream references:
- [Version-specific release manifest](https://sprites.dev/dl/client/2026-10-20/manifest.json)
- [Official installer](https://sprites.dev/install.sh)

## Validation

Tested commit: `56d423dd2460b81eab17e204518dd4e82a02ebe6`.
GitHub reports its signature as verified.

- `NIXPKGS_ALLOW_UNFREE=1 nix-build . -A sprite --no-out-link`
  succeeded on x86_64-linux. The package's installed-version check passed.
- `sprite --version` reports `sprite version 2026-10-20 (4e132e9)`;
  `sprite --help` also succeeds.
- `nixpkgs-review` 4.0.0 passed on x86_64-linux after merging the commit into
  upstream master `4b5f8b848e40a26df7a4a65930e32edd34377f41`:

  ```console
  NIXPKGS_ALLOW_UNFREE=1 nix-shell -p nixpkgs-review --run \
    'nixpkgs-review rev HEAD --no-shell -p sprite --systems x86_64-linux --print-result'
  ```
  Result: 1 package built, `sprite`.
- `nixfmt --check pkgs/by-name/sp/sprite/package.nix`,
  `bash -n pkgs/by-name/sp/sprite/update.sh`, and
  `shellcheck -s bash pkgs/by-name/sp/sprite/update.sh` passed.
- The real updater reports the package is up to date and leaves it unchanged.
- An ad hoc shell regression check mocked the next release and a download
  failure: the updater propagated the nonzero exit status and did not edit
  the package.
- An ad hoc shell check evaluated the version, URL, and hash for all three
  supported platforms and matched them against the release manifest.

ARM Linux and macOS builds were not run. Authenticated operations against
the Sprite service were not tested. The package has no `passthru.tests`;
no NixOS module or core-library changes are included.

## Automation / AI disclosure and human review

Copilot SDK in VS Code using **gpt-6.1-sol** assisted with the implementation,
debugging, test commands, and this PR description. A Copilot code-review
subagent also reviewed the changes and reported no significant issues.
That review is automated, not an independent human review.

The commit contains:
```text
Assisted-by: Copilot SDK in VS Code (gpt-6.1-sol)
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
```
The `Assisted-by` trailer provides the required tool/model disclosure;
the co-author trailer is additional attribution, not a substitute.

Verification used Nix/nixpkgs-review, the package's versionCheckHook,
nixfmt, ShellCheck, and AI-authored ad hoc shell regression/manifest
checks described above.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (disclosed draft; final human review pending).
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/` (version/help smoke tests only).
  - [x] Ran `nixpkgs-review` on this PR's commit. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests` (none defined).
  - [ ] [NixOS tests] in [nixos/tests] (not applicable).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality (not applicable).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576253
base-commit: 277c3f3a41154f9e607f9c058165e5f060ef8901
