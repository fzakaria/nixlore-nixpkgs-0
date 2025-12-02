From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3.pkgs.beets: allow to override passthru
Date: Tue, 02 Dec 2025 11:28:21 +0000
Message-ID: <467091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467091
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:
```diff
diff --git i/pkgs/top-level/python-packages.nix w/pkgs/top-level/python-packages.nix
index 6051daa09f6a..2dde3c3c327b 100644
--- i/pkgs/top-level/python-packages.nix
+++ w/pkgs/top-level/python-packages.nix
@@ -1871,6 +1871,25 @@ self: super: with self; {
   beets = callPackage ../development/python-modules/beets {
     inherit (pkgs) chromaprint;
   };
+  beets-test = let
+    # Not using `overridePythonAttrs` because it doesn't produce a derivation
+    # with a `.override` method, as required later.
+    patched = beets.overrideAttrs(oldAttrs: {
+      patches = oldAttrs.patches ++ [
+        (pkgs.fetchpatch {
+          name = "beets-importsource-plugin.patch";
+          url = "https://github.com/beetbox/beets/commit/9608ec0925979356fb7bf3a870fbde760362a973.patch";
+          hash = "sha256-wseJe+2jS7hsKKJ5jWrkBlPmOkVwLhPS23PRMqAR7is=";
+        })
+      ];
+      passthru = lib.recursiveUpdate oldAttrs.passthru {
+        plugins.builtins.importsource = {};
+      };
+    });
+  in
+    patched.override {
+      beets = patched;
+    };
 
   beets-alternatives = callPackage ../development/python-modules/beets-alternatives { };
 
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/467091
base-commit: edd5b38be54d222c74caf60810cf9f47598183a6
