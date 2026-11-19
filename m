From: "fabiob" <fabiob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gpaste: 45.5 -> 51.3
Date: Thu, 19 Nov 2026 05:39:06 +0000
Message-ID: <590232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590232
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a `gpaste` update from 45.5 to [51.3](https://github.com/Keruspe/GPaste/blob/v51.3/NEWS), the release series for GNOME Shell 51. The 45.x extension declares support only up to GNOME Shell 50, so it is rejected on the 51.1 that nixpkgs now ships; 51.3 names 51 in its `metadata.json` and loads.

Supersedes #581644, which targets the GNOME 50 series.

This bump comes with some unavoidable packaging changes:

- Dropped `fix-paths.patch`. 51.3 reworked the settings lookup (`create_g_settings` no longer exists), and the extension finds `org.gnome.GPaste` through the session's `XDG_DATA_DIRS`, which `programs.gpaste` already puts in place. The extension loads as `ENABLED` on GNOME Shell 51.1 without the patch. NOTE: a direct package install or home-manager might need manual setting of `XDG_DATA_DIRS` so it contains the schema dirs.
- Dropped `gjs` and `gtk3`: the 51.3 configure no longer looks for them.
- Added the optional features' dependencies: `libsodium`, `sqlite`, `libsecret` and `libpwquality`, and enabled those features explicitly in mesonFlags instead of relying on `-Dauto_features=enabled`. The default storage backend stays `file`, so the history format is unchanged.

These are new build options in the 50/51 series (45.5 had none of them). The package requests them explicitly:

- `-Dencryption=enabled` (libsodium): encrypted histories, `encrypted-file` and `encrypted-sqlite` backends.
- `-Dsqlite=enabled` (sqlite3): the SQLite storage backend.
- `-Dlibsecret=enabled` (libsecret): keep the encryption passphrase in the keyring. Requires encryption, which is why both are enabled.
- `-Dpwquality=enabled` (libpwquality): rate the strength of new passphrases and of password items.

All of them are opt-in at runtime: the default backend stays `file` and nothing is encrypted unless the user asks for it.

For the extension to work, we also had to add `mutter` and the libraries its pkg-config file needs for cflags, since it now also builds an opt-in in-shell daemon that links `libmutter-51`.

We also passed `dbus-interfaces-dir`; the configure otherwise asks `dbus` for it.

## Release notes

A note was added to the Nixpkgs 27.05 release notes: the GTK 4 port drops `libgpaste-gtk3`, the D-Bus interface moved to `org.gnome.GPaste3`, the extension requires GNOME Shell 51, and on first start the daemon offers to migrate the existing history to one of the new storage backends.

## Testing

Built and ran on NixOS with GNOME 51.1 on real hardware: the daemon, `gpaste-client`, the graphical tool, the preferences and the shell extension all work, and copied text shows up in the history. `nixpkgs-review rev HEAD` builds `gpaste` and `nixpkgs-manual`; `ci/nixpkgs-vet.sh master` passes.

The thing that surprised me was the switch: with `nixos-rebuild switch`, once the switch was completed, a dialog popped up asking me to decide on a storage backend. It looks like the dialog opens every time the daemon acquires the bus name until the user chooses, skipping the dialog will make it reopen at the next start.

I've migrated the storage backend to encrypted SQLite and it worked just fine.

## AI disclosure

Assisted-by: OpenCode (DeepSeek V4.1 Flash). It diagnosed the build failures, drafted the packaging changes and the release note. I reviewed the changes, built them, and tested them on GNOME 51.1.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#nixpkgs-review-usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590232
base-commit: c555305170f8bdcc9d420912c04cdf3d6d61d08c
