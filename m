From: "jonasdedden-bfl" <jonasdedden-bfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify: 1.2.98.301 -> 1.3.5.3058 on darwin
Date: Mon, 19 Oct 2026 13:12:11 +0000
Message-ID: <575992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575992
X-GitHub-Login: jonasdedden-bfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the darwin build of Spotify. The Linux snap is unchanged (still the latest stable on Snapcraft, 1.2.95).

- Uses an existing Wayback Machine snapshot of `SpotifyARM64.dmg` (2026-10-16), as required by the comment in `darwin.nix`; verified the snapshot timestamp exists and that the DMG's `Info.plist` reports `CFBundleVersion` 1.3.5.3058.
- No other changes.

Note (pre-existing, unrelated to this bump): `codesign --verify --deep --strict` on the built `Spotify.app` reports "code has no resources but signature indicates they must be present"; the current 1.2.98.301 build in Nixpkgs shows the same, while the app inside the original DMG verifies fine.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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

**AI disclosure:** this change and this description were prepared with Claude Code (claude-opus-5-5): finding the new versions, computing hashes, building on aarch64-darwin and drafting the text. The commit carries an `Assisted-by:` trailer. Opened as a draft until I've reviewed it myself.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575992
base-commit: b501b3774725275375077eb5babd38ed4a688a94
