From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_cryptomator:_fix_GTK_file_chooser_drawing_failure_d?= =?utf-8?q?ue_to_freetype_con=E2=80=A6?=
Date: Thu, 02 Apr 2026 07:17:23 +0000
Message-ID: <505932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505932
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a user selects "Open Existing Vault" the file dialog does not properly display. This PR fixes the drawing failure for widget 'GtkFileChooserDialog': error occurred in libfreetype.
Adding freetype to LD_LIBRARY_PATH ensures a consistent ABI is used.
```output
(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkLabel': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkBox': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkEventBox': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkRevealer': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkSidebarRow': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkListBox': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkViewport': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkPlacesSidebar': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkPaned': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkBox': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkFileChooserWidget': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkBox': error occurred in libfreetype

(java:5550): Gtk-WARNING **: 02:39:45.666: drawing failure for widget 'GtkFileChooserDialog': error occurred in libfreetype

```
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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505932
base-commit: f6ba52fb13545014793832a6ac14549f28b9b25b
