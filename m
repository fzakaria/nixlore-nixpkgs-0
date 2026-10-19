From: "jonasdedden-bfl" <jonasdedden-bfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] karabiner-elements: 15.7.0 -> 16.3.0, karabiner-dk: 6.6.0 -> 8.6.0
Date: Mon, 19 Oct 2026 13:12:25 +0000
Message-ID: <575998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575998
X-GitHub-Login: jonasdedden-bfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Karabiner-Elements and its DriverKit virtual HID device.

- karabiner-dk: 6.6.0 -> 8.6.0 (https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice/releases/tag/v8.6.0)
- karabiner-elements: 15.7.0 -> 16.3.0 (https://github.com/pqrs-org/Karabiner-Elements/releases/tag/v16.3.0)
  - 16.0.0 removed `Library/Application Support/org.pqrs/Karabiner-Elements/package-version` from the installer payload, so the install phase now writes the `version` file from `finalAttrs.version` instead of copying it.
  - Upstream note from 16.0.0: Karabiner-Core-Service now requires Accessibility permission.

This overlaps with #517113 (which targets 16.0.0 and does not handle the removed `package-version` file); happy to close this in favour of that one if it gets updated.

Both packages build on aarch64-darwin. I have **not** run Karabiner 16 itself: on my machine Karabiner is used through nix-darwin's `services.karabiner-elements`, which only supports 14.x (nix-darwin/nix-darwin#1041). Pre-existing and unrelated to this bump: the `postPatch` that rewrites launchd plists invalidates the code signature of the `*v2.app` helper bundles (same as in 15.7.0).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575998
base-commit: b501b3774725275375077eb5babd38ed4a688a94
