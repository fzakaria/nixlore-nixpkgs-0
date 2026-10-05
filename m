From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tinycast: 0.10.3-beta.72 -> 0.11.13-beta.111
Date: Mon, 05 Oct 2026 00:40:44 +0000
Message-ID: <570330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570330
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump of Tinycast's beta channel, produced by the package's `passthru.updateScript`. Built and launched on aarch64-darwin.

Changelog: https://github.com/abue-ammar/tinycast/releases/tag/v0.11.13-beta.111
Full diff: https://github.com/abue-ammar/tinycast/compare/v0.10.3-beta.72...v0.11.13-beta.111

No breaking changes, and nothing in the derivation needs adjusting: across every release in between, the bundle name `Tinycast Beta.app` (so `sourceRoot` stays as is), the bundle identifier `com.tinycast.app.beta`, the `Tinycast-${version}.dmg` asset naming and `LSMinimumSystemVersion` (26.0) are unchanged — the last checked by building both versions and diffing `Info.plist`.

One user-visible change, from v0.10.5 ([abue-ammar/tinycast#380](https://github.com/abue-ammar/tinycast/pull/380)): clipboard history and learned data moved out of `~/Library/Caches`, which is excluded from Time Machine and reclaimed under disk pressure. A one-time migration rewrites the absolute image paths in the database, so existing history survives the update.

The package has been pinned at 0.10.3-beta.72 since #557439 because @r-ryantm cannot verify darwin-only packages on its x86_64-linux infrastructure: it runs the update script, then stops at the build ([nixpkgs-update#513](https://github.com/nix-community/nixpkgs-update/issues/513), [logs](https://nixpkgs-update-logs.nixos.org/tinycast/)).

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

Disclosure per the automation/AI policy: this pull request summary and the update workflow were prepared with Claude Code (Claude Opus 5); the commit carries an `Assisted-by:` trailer. The diff is the verbatim output of the in-tree `pkgs/by-name/ti/tinycast/update.sh`, and I reviewed it and the build result myself.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570330
base-commit: 0449048ae2e060638090da506173ba0b53ffb6aa
