From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] libfilezilla: 0.57.0 -> 0.58.0; fzssh: 1.4.0 -> 1.5.0; filezilla: support darwin
Date: Thu, 29 Oct 2026 10:16:27 +0000
Message-ID: <580451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580451
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**ibfilezilla: 0.57.0 -> 0.58.0, unbreak on darwin**

Marked broken in https://github.com/NixOS/nixpkgs/pull/420458 after Hydra failures on 0.49.0. 0.57.0 and 0.58.0 both build fine on aarch64-darwin now.

**fzssh: 1.4.0 -> 1.5.0**

Requires libfilezilla >= 0.58.0. Also drops inputs left over from the old autotools build (`autoreconfHook`, `gettext`, `gnutls`, `libiconv`, `libxcrypt`).

**filezilla: support darwin**

- The engine library uses pugixml without linking it. GNU ld accepts the undefined symbols in a shared library, but ld64 does not, so `$(PUGIXML_LIBS)` is now linked explicitly.
- On macOS, FileZilla only loads its resources from the app bundle's `SharedSupport` directory, so upstream's `FileZilla.app` is now installed to `$out/Applications` (without the vendored dylibs in `Frameworks`, which the installed binary doesn't use) and `bin/filezilla` wraps it.
- `dbus`, `gtk3`, `wrapGAppsHook3` and `xdg-utils` are only used with wxGTK, so they are Linux-only now.

**All three packages**

- Enable `__structuredAttrs` (and `strictDeps` for libfilezilla).
- Enable the upstream test suites. libfilezilla's `string_test` needs a UTF-8 locale, and its `socket_test` needs `__darwinAllowLocalNetworking`.
- Add `passthru.updateScript`. nix-update can't list versions from sources.archlinux.org ("We can only get the latest version from codeberg/crates.io/gitea/github/gitlab/pypi/savannah/sourcehut/rubygems/npm projects"), so these use `directoryListingUpdater`, which reads the directory of `src.url`. Tested by setting fzssh back to 1.4.0 and running `maintainers/scripts/update.nix`: it updated to 1.5.0 with the correct hash.

**Testing**

On both x86_64-linux and aarch64-darwin:
- All three packages build and their test suites pass (libfilezilla `test` + `ratelimit_test`, fzssh `keyfile_test`, filezilla `test` + `gui_test`); `fzssh.tests.pkg-config` passes.
- filezilla starts (under Xvfb on Linux), links against fzssh 1.5.0 and libfilezilla 0.58.0, and creates its config and layout files.

Manually tested on aarch64-darwin and x86_64-linux:
- FileZilla launches with the right icon (on macOS, FileZilla.app from the Applications folder).
- Connections over explicit FTP over TLS and over SFTP work as expected.
- Transfers work: a large file downloads at the expected speed, a folder with thousands of small files transfers fine, and the overwrite prompt appears.
- Switching the icon theme and the language works (on macOS, both load from the bundle's resources).
- Site Manager entries persist across restarts.

Prepared with AI assistance: Claude Code (claude-opus-5-5). I reviewed the change myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580451
base-commit: e904b6314712d431b4a2e8954017ac8f3baf7939
