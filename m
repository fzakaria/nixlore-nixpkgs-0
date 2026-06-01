From: "0xSA7" <0xSA7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] coulomb: fix wrapper injection and missing GUI icons
Date: Mon, 01 Jun 2026 08:37:19 +0000
Message-ID: <526664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526664
X-GitHub-Login: 0xSA7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coulomb couldn't display gtk icons like`system-restart-symbolic`and was throwing `Gdk-CRITICAL` errors ([debugging logs](https://gist.github.com/0xSA7/17a7c9a5f4228c74636ea95b157d15fc))

the cause was lifecycle issue introduced in https://github.com/NixOS/nixpkgs/pull/406870#discussion_r2090931170  the package was generating its wrapper during the `installPhase` using `makeWrapper`. However, `wrapGAppsHook4` produce the args of the warpper later during the `fixupPhase`. that's why the wrapper missed the entries needed by gtk to discover icon themes

additionally, even with the icon paths available, the application failed to load svg icons. Since the app uses GTK, the underlying `gdk-pixbuf` requires `librsvg` to properly render vector graphics, and it was missing from the build inputs also so [this upstream issue exists](https://github.com/hamza-algohary/Coulomb/issues/12) as a fix:
- Reordered the wrapper generation from `installPhase` to the `postFixup` phase to ensure GUI environment variables are correctly injected to gtk.
- Added `adwaita-icon-theme` and `librsvg` to `buildInputs` to provide the base icons and enable svg rendering support.

## Things done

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/526664
base-commit: a180a3de6f0865e654612f23973fdb96951ade8f
