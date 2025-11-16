From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] librsvg: fix GDK-Pixbuf SVG loader on Darwin
Date: Sun, 16 Nov 2025 14:07:30 +0000
Message-ID: <462245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462245
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The switch to Meson causes an issue on Darwin, where the GDK-Pixbuf loader is installed with a .dylib extension instead
of a .so extension.  This fixes the file extension, the @rpath-reference and the install name of the loader library.

see https://gitlab.gnome.org/GNOME/librsvg/-/merge_requests/1049
see https://gitlab.gnome.org/GNOME/glib/-/issues/1413
see also #41559

## Diff of `loaders.cache`
```patch
--- before/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
+++ after/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
@@ -83,6 +83,13 @@
 # Automatically generated file, do not edit
 # Created by gdk-pixbuf-query-loaders from gdk-pixbuf-2.44.3
 #
-# LoaderDir = /nix/store/9a9sx34jkq25cqykvspgkl74c590qss7-librsvg-2.61.2/lib/gdk-pixbuf-2.0/2.10.0/loaders
+# LoaderDir = /nix/store/bp3viibh3qiiqg25iw40za39ixklai5l-librsvg-2.61.2/lib/gdk-pixbuf-2.0/2.10.0/loaders
 #
+"/nix/store/bp3viibh3qiiqg25iw40za39ixklai5l-librsvg-2.61.2/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so"
+"svg" 6 "gdk-pixbuf" "Scalable Vector Graphics" "LGPL"
+"image/svg+xml" "image/svg" "image/svg-xml" "image/vnd.adobe.svg+xml" "text/xml-svg" "image/svg+xml-compressed" ""
+"svg" "svgz" "svg.gz" ""
+" <svg" "*    " 100
+" <!DOCTYPE svg" "*             " 100
+
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462245
base-commit: b0bc7140befd3692082e92c90d825279613af3ef
