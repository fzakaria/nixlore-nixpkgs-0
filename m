From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mozc: make ibus dependency optional (opt-in)
Date: Mon, 26 Jan 2026 02:04:08 +0000
Message-ID: <483843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Things done**
Added option `withIbus` to enable/disable ibus integration of `mozc`. Exposing a near-minimal mozc package (with emacs frontend).

**Implications**
- This can be helpful for non-users of ibus in reducing their build size by removing the `ibus` dependency. The package `mozc` now builds the mozc server and the emacs frontend, without the ibus component (as opposed to`ibus-engines.mozc` which build with ibus integration).
 - `fcitx5-mozc` would depends on the variant without `ibus`, which seems also more reasonable than the current behavior.
 - Users configuring their system using `(pkgs.)mozc` would obtain a non-ibus version, possibly breaking configurations. As the [NixOS Packages Search](https://search.nixos.org/packages) turns up `ibus-engines.mozc` alone, I expect this scenario to be uncommon.

**Minor changes**
 - Ibus icons are now symlinks to `share/icons/mozc/*`

**Alternative approaches**
- Make `ibus-engines.mozc` solely the `ibus` component, while `mozc` contains mozc and the emacs helper.

---
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483843
base-commit: 3b26dccff48aad2667f50bea883302181bd1fe01
