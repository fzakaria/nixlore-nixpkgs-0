From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc/treewide: migrate inline includes to nav.json
Date: Thu, 20 Aug 2026 10:22:15 +0000
Message-ID: <554651.patch.6f88f7876719@nixpkgs.nixlore.dev>
In-Reply-To: <554651@nixpkgs.nixlore.dev>
References: <554651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554651/commits/6f88f7876719c16e80de338df370605f8b05f5fa
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers.md                        |  12 -
 doc/build-helpers/images.md                 |   9 -
 doc/build-helpers/special.md                |  10 -
 doc/contributing.md                         |   9 -
 doc/development.md                          |   4 -
 doc/functions.md                            |   8 -
 doc/getting-started/getting-started.part.md |   5 -
 doc/hooks/index.md                          |  53 --
 doc/interoperability.md                     |   4 -
 doc/languages-frameworks/index.md           |  53 --
 doc/lib.md                                  |   5 -
 doc/manual.md.in                            |  21 -
 doc/modules/index.md                        |   4 -
 doc/nav.json                                | 702 +++++++++++++++++++-
 doc/packages/index.md                       |  36 -
 doc/packages/treefmt.section.md             |   5 -
 doc/stdenv.md                               |   9 -
 doc/toolchains.md                           |   4 -
 doc/using-nixpkgs.md                        |   8 -
 19 files changed, 701 insertions(+), 260 deletions(-)

diff --git a/doc/build-helpers.md b/doc/build-helpers.md
index 8b38a79ceff4..8c201cbfb306 100644
--- a/doc/build-helpers.md
+++ b/doc/build-helpers.md
@@ -15,15 +15,3 @@ In addition, it offers various options to customize parts of the builds.
 There is no uniform interface for build helpers.
 [Trivial build helpers](#chap-trivial-builders) and [fetchers](#chap-pkgs-fetchers) have various input types for convenience.
 [Language- or framework-specific build helpers](#chap-language-support) usually follow the style of `stdenv.mkDerivation`, which accepts an attribute set or a fixed-point function taking an attribute set.
-
-```{=include=} chapters
-build-helpers/fixed-point-arguments.chapter.md
-build-helpers/fetchers.chapter.md
-build-helpers/trivial-build-helpers.chapter.md
-build-helpers/testers.chapter.md
-build-helpers/dev-shell-tools.chapter.md
-build-helpers/special.md
-build-helpers/images.md
-hooks/index.md
-packages/index.md
-```
diff --git a/doc/build-helpers/images.md b/doc/build-helpers/images.md
index 033891fcef48..5e4248391a36 100644
--- a/doc/build-helpers/images.md
+++ b/doc/build-helpers/images.md
@@ -1,12 +1,3 @@
 # Images {#chap-images}
 
 This chapter describes tools for creating various types of images.
-
-```{=include=} sections
-images/appimagetools.section.md
-images/dockertools.section.md
-images/ocitools.section.md
-images/portableservice.section.md
-images/makediskimage.section.md
-images/binarycache.section.md
-```
diff --git a/doc/build-helpers/special.md b/doc/build-helpers/special.md
index 58ff18054c6e..0752ee249f48 100644
--- a/doc/build-helpers/special.md
+++ b/doc/build-helpers/special.md
@@ -1,13 +1,3 @@
 # Special build helpers {#chap-special}
 
 This chapter describes several special build helpers.
-
-```{=include=} sections
-special/buildenv.section.md
-special/fakenss.section.md
-special/fhs-environments.section.md
-special/makesetuphook.section.md
-special/mkshell.section.md
-special/vm-tools.section.md
-special/checkpoint-build.section.md
-```
diff --git a/doc/contributing.md b/doc/contributing.md
index 3215dbe32bec..ce790760c3e7 100644
--- a/doc/contributing.md
+++ b/doc/contributing.md
@@ -1,10 +1 @@
 # Contributing to Nixpkgs {#part-contributing}
-
-```{=include=} chapters
-contributing/quick-start.chapter.md
-contributing/coding-conventions.chapter.md
-contributing/submitting-changes.chapter.md
-contributing/vulnerability-roundup.chapter.md
-contributing/reviewing-contributions.chapter.md
-contributing/contributing-to-documentation.chapter.md
-```
diff --git a/doc/development.md b/doc/development.md
index 651150420aee..19d10f728922 100644
--- a/doc/development.md
+++ b/doc/development.md
@@ -4,7 +4,3 @@ This section shows you how Nixpkgs is developed and how you can interact with th
 If you are interested in contributing yourself, see [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
 
 <!-- In the future this section should also include: How to test pull requests, how to know if pull requests are available in channels, etc. -->
-
-```{=include=} chapters
-development/opening-issues.chapter.md
-```
diff --git a/doc/functions.md b/doc/functions.md
index 5d4a58d50be2..9ea486eb2b30 100644
--- a/doc/functions.md
+++ b/doc/functions.md
@@ -1,11 +1,3 @@
 # Functions reference {#chap-functions}
 
 The Nixpkgs repository has several utility functions to manipulate Nix expressions.
-
-```{=include=} sections
-functions/library.md
-functions/generators.section.md
-functions/debug.section.md
-functions/prefer-remote-fetch.section.md
-functions/nix-gitignore.section.md
-```
diff --git a/doc/getting-started/getting-started.part.md b/doc/getting-started/getting-started.part.md
index 4fffd1033fd0..9b4512834e33 100644
--- a/doc/getting-started/getting-started.part.md
+++ b/doc/getting-started/getting-started.part.md
@@ -1,6 +1 @@
 # Getting started {#getting-started}
-
-```{=include=} chapters
-first-package.chapter.md
-dev-environments.md
-```
diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index a97793d0ae7a..8213f9efc568 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -4,56 +4,3 @@ Nixpkgs has several hook packages that augment the stdenv phases.
 
 The stdenv built-in hooks are documented in [](#ssec-setup-hooks).
 
-```{=include=} sections
-autoconf.section.md
-automake.section.md
-autopatchcil.section.md
-autopatchelf.section.md
-aws-c-common.section.md
-bmake.section.md
-breakpoint.section.md
-cernlib.section.md
-check-phase-thread-limit-hook.section.md
-cmake.section.md
-desktop-file-utils.section.md
-gdk-pixbuf.section.md
-gnome.section.md
-haredo.section.md
-installShellFiles.section.md
-installFonts.section.md
-juce.section.md
-julec.section.md
-just.section.md
-libglycin.section.md
-libiconv.section.md
-libxml2.section.md
-memcached-test-hook.section.md
-meson.section.md
-mpi-check-hook.section.md
-ninja.section.md
-nodejs-install-executables.section.md
-nodejs-install-manuals.section.md
-npm-build-hook.section.md
-npm-config-hook.section.md
-npm-install-hook.section.md
-patch-rc-path-hooks.section.md
-perl.section.md
-pkg-config.section.md
-pnpm.section.md
-postgresql-test-hook.section.md
-premake.section.md
-python.section.md
-redis-test-hook.section.md
-scons.section.md
-tauri.section.md
-tetex-tex-live.section.md
-udevCheckHook.section.md
-unzip.section.md
-validatePkgConfig.section.md
-versionCheckHook.section.md
-waf.section.md
-writable-tmpdir-as-home-hook.section.md
-zig.section.md
-xcbuild.section.md
-xfce4-dev-tools.section.md
-```
diff --git a/doc/interoperability.md b/doc/interoperability.md
index 21a88116d307..ffa6a3479f25 100644
--- a/doc/interoperability.md
+++ b/doc/interoperability.md
@@ -1,5 +1 @@
 # Interoperability Standards {#part-interoperability}
-
-```{=include=} chapters
-interoperability/cyclonedx.md
-```
diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index 8aef3ffd062f..8b1da9c0e3bf 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -53,56 +53,3 @@ Each supported language or software ecosystem has its own package set named `<la
   …
   ```
   :::
-
-```{=include=} sections
-agda.section.md
-android.section.md
-astal.section.md
-beam.section.md
-chicken.section.md
-cosmic.section.md
-crystal.section.md
-cuda.section.md
-cuelang.section.md
-dart.section.md
-dhall.section.md
-dlang.section.md
-dotnet.section.md
-emscripten.section.md
-factor.section.md
-gnome.section.md
-go.section.md
-gradle.section.md
-hare.section.md
-haskell.section.md
-hy.section.md
-idris.section.md
-idris2.section.md
-ios.section.md
-java.section.md
-javascript.section.md
-julia.section.md
-lean4.section.md
-lisp.section.md
-lua.section.md
-maven.section.md
-nim.section.md
-ocaml.section.md
-octave.section.md
-perl.section.md
-php.section.md
-pkg-config.section.md
-python.section.md
-qt.section.md
-r.section.md
-rocq.section.md
-ruby.section.md
-rust.section.md
-scheme.section.md
-swift.section.md
-tcl.section.md
-texlive.section.md
-typst.section.md
-vim.section.md
-neovim.section.md
-```
diff --git a/doc/lib.md b/doc/lib.md
index 2c3105333ed0..26b2ae25c97e 100644
--- a/doc/lib.md
+++ b/doc/lib.md
@@ -1,6 +1 @@
 # Nixpkgs `lib` {#id-1.4}
-
-```{=include=} chapters
-functions.md
-module-system/module-system.chapter.md
-```
diff --git a/doc/manual.md.in b/doc/manual.md.in
index e22d5b6773f9..6105830f4bdd 100644
--- a/doc/manual.md.in
+++ b/doc/manual.md.in
@@ -1,27 +1,6 @@
 # Nixpkgs Manual {#nixpkgs-manual}
 ## Version @MANUAL_VERSION@
 
-```{=include=} chapters
-preface.chapter.md
-```
-
-```{=include=} parts
-getting-started/getting-started.part.md
-using-nixpkgs.md
-lib.md
-stdenv.md
-toolchains.md
-build-helpers.md
-modules/index.md
-development.md
-contributing.md
-interoperability.md
-```
-
-```{=include=} chapters
-languages-frameworks/index.md
-```
-
 ```{=include=} appendix html:into-file=//release-notes.html
 release-notes/release-notes.md
 ```
diff --git a/doc/modules/index.md b/doc/modules/index.md
index af4897f11d6d..50c7f2abae1c 100644
--- a/doc/modules/index.md
+++ b/doc/modules/index.md
@@ -4,9 +4,5 @@ The Nixpkgs repository provides [Module System] modules for various purposes.
 
 The following sections are organized by [module class].
 
-```{=include=} chapters
-generic.chapter.md
-```
-
 [Module System]: https://nixos.org/manual/nixpkgs/unstable/#module-system
 [module class]: https://nixos.org/manual/nixpkgs/unstable/#module-system-lib-evalModules-param-class
diff --git a/doc/nav.json b/doc/nav.json
index 8c564c94294d..1ede5016dabd 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -1,4 +1,704 @@
 {
   "open": [],
-  "items": []
+  "items": [
+    {
+      "file": "preface.chapter.md"
+    },
+    {
+      "label": "Getting started",
+      "id": "getting-started",
+      "children": [
+        {
+          "file": "getting-started/getting-started.part.md"
+        },
+        {
+          "file": "getting-started/first-package.chapter.md"
+        },
+        {
+          "file": "getting-started/dev-environments.md"
+        }
+      ]
+    },
+    {
+      "label": "Using Nixpkgs",
+      "id": "part-using",
+      "children": [
+        {
+          "file": "using-nixpkgs.md"
+        },
+        {
+          "file": "channels.chapter.md"
+        },
+        {
+          "file": "using/platform-support.chapter.md"
+        },
+        {
+          "file": "using/configuration.chapter.md"
+        },
+        {
+          "file": "using/overlays.chapter.md"
+        },
+        {
+          "file": "using/overrides.chapter.md"
+        }
+      ]
+    },
+    {
+      "label": "Nixpkgs lib",
+      "id": "id-1.4",
+      "children": [
+        {
+          "file": "lib.md"
+        },
+        {
+          "label": "Functions reference",
+          "id": "chap-functions",
+          "children": [
+            {
+              "file": "functions.md"
+            },
+            {
+              "file": "functions/library.md"
+            },
+            {
+              "file": "functions/generators.section.md"
+            },
+            {
+              "file": "functions/debug.section.md"
+            },
+            {
+              "file": "functions/prefer-remote-fetch.section.md"
+            },
+            {
+              "file": "functions/nix-gitignore.section.md"
+            }
+          ]
+        },
+        {
+          "file": "module-system/module-system.chapter.md"
+        }
+      ]
+    },
+    {
+      "label": "Standard environment",
+      "id": "part-stdenv",
+      "children": [
+        {
+          "file": "stdenv.md"
+        },
+        {
+          "file": "stdenv/stdenv.chapter.md"
+        },
+        {
+          "file": "stdenv/meta.chapter.md"
+        },
+        {
+          "file": "stdenv/passthru.chapter.md"
+        },
+        {
+          "file": "stdenv/multiple-output.chapter.md"
+        },
+        {
+          "file": "stdenv/cross-compilation.chapter.md"
+        },
+        {
+          "file": "stdenv/platform-notes.chapter.md"
+        }
+      ]
+    },
+    {
+      "label": "Toolchains",
+      "id": "part-toolchains",
+      "children": [
+        {
+          "file": "toolchains.md"
+        },
+        {
+          "file": "toolchains/llvm.chapter.md"
+        }
+      ]
+    },
+    {
+      "label": "Build helpers",
+      "id": "part-builders",
+      "children": [
+        {
+          "file": "build-helpers.md"
+        },
+        {
+          "file": "build-helpers/fixed-point-arguments.chapter.md"
+        },
+        {
+          "file": "build-helpers/fetchers.chapter.md"
+        },
+        {
+          "file": "build-helpers/trivial-build-helpers.chapter.md"
+        },
+        {
+          "file": "build-helpers/testers.chapter.md"
+        },
+        {
+          "file": "build-helpers/dev-shell-tools.chapter.md"
+        },
+        {
+          "label": "Special build helpers",
+          "id": "chap-special",
+          "children": [
+            {
+              "file": "build-helpers/special.md"
+            },
+            {
+              "file": "build-helpers/special/buildenv.section.md"
+            },
+            {
+              "file": "build-helpers/special/fakenss.section.md"
+            },
+            {
+              "file": "build-helpers/special/fhs-environments.section.md"
+            },
+            {
+              "file": "build-helpers/special/makesetuphook.section.md"
+            },
+            {
+              "file": "build-helpers/special/mkshell.section.md"
+            },
+            {
+              "file": "build-helpers/special/vm-tools.section.md"
+            },
+            {
+              "file": "build-helpers/special/checkpoint-build.section.md"
+            }
+          ]
+        },
+        {
+          "label": "Images",
+          "id": "chap-images",
+          "children": [
+            {
+              "file": "build-helpers/images.md"
+            },
+            {
+              "file": "build-helpers/images/appimagetools.section.md"
+            },
+            {
+              "file": "build-helpers/images/dockertools.section.md"
+            },
+            {
+              "file": "build-helpers/images/ocitools.section.md"
+            },
+            {
+              "file": "build-helpers/images/portableservice.section.md"
+            },
+            {
+              "file": "build-helpers/images/makediskimage.section.md"
+            },
+            {
+              "file": "build-helpers/images/binarycache.section.md"
+            }
+          ]
+        },
+        {
+          "label": "Hooks reference",
+          "id": "chap-hooks",
+          "children": [
+            {
+              "file": "hooks/index.md"
+            },
+            {
+              "file": "hooks/autoconf.section.md"
+            },
+            {
+              "file": "hooks/automake.section.md"
+            },
+            {
+              "file": "hooks/autopatchcil.section.md"
+            },
+            {
+              "file": "hooks/autopatchelf.section.md"
+            },
+            {
+              "file": "hooks/aws-c-common.section.md"
+            },
+            {
+              "file": "hooks/bmake.section.md"
+            },
+            {
+              "file": "hooks/breakpoint.section.md"
+            },
+            {
+              "file": "hooks/cernlib.section.md"
+            },
+            {
+              "file": "hooks/check-phase-thread-limit-hook.section.md"
+            },
+            {
+              "file": "hooks/cmake.section.md"
+            },
+            {
+              "file": "hooks/desktop-file-utils.section.md"
+            },
+            {
+              "file": "hooks/gdk-pixbuf.section.md"
+            },
+            {
+              "file": "hooks/gnome.section.md"
+            },
+            {
+              "file": "hooks/haredo.section.md"
+            },
+            {
+              "file": "hooks/installShellFiles.section.md"
+            },
+            {
+              "file": "hooks/installFonts.section.md"
+            },
+            {
+              "file": "hooks/juce.section.md"
+            },
+            {
+              "file": "hooks/julec.section.md"
+            },
+            {
+              "file": "hooks/just.section.md"
+            },
+            {
+              "file": "hooks/libglycin.section.md"
+            },
+            {
+              "file": "hooks/libiconv.section.md"
+            },
+            {
+              "file": "hooks/libxml2.section.md"
+            },
+            {
+              "file": "hooks/memcached-test-hook.section.md"
+            },
+            {
+              "file": "hooks/meson.section.md"
+            },
+            {
+              "file": "hooks/mpi-check-hook.section.md"
+            },
+            {
+              "file": "hooks/ninja.section.md"
+            },
+            {
+              "file": "hooks/nodejs-install-executables.section.md"
+            },
+            {
+              "file": "hooks/nodejs-install-manuals.section.md"
+            },
+            {
+              "file": "hooks/npm-build-hook.section.md"
+            },
+            {
+              "file": "hooks/npm-config-hook.section.md"
+            },
+            {
+              "file": "hooks/npm-install-hook.section.md"
+            },
+            {
+              "file": "hooks/patch-rc-path-hooks.section.md"
+            },
+            {
+              "file": "hooks/perl.section.md"
+            },
+            {
+              "file": "hooks/pkg-config.section.md"
+            },
+            {
+              "file": "hooks/pnpm.section.md"
+            },
+            {
+              "file": "hooks/postgresql-test-hook.section.md"
+            },
+            {
+              "file": "hooks/premake.section.md"
+            },
+            {
+              "file": "hooks/python.section.md"
+            },
+            {
+              "file": "hooks/redis-test-hook.section.md"
+            },
+            {
+              "file": "hooks/scons.section.md"
+            },
+            {
+              "file": "hooks/tauri.section.md"
+            },
+            {
+              "file": "hooks/tetex-tex-live.section.md"
+            },
+            {
+              "file": "hooks/udevCheckHook.section.md"
+            },
+            {
+              "file": "hooks/unzip.section.md"
+            },
+            {
+              "file": "hooks/validatePkgConfig.section.md"
+            },
+            {
+              "file": "hooks/versionCheckHook.section.md"
+            },
+            {
+              "file": "hooks/waf.section.md"
+            },
+            {
+              "file": "hooks/writable-tmpdir-as-home-hook.section.md"
+            },
+            {
+              "file": "hooks/zig.section.md"
+            },
+            {
+              "file": "hooks/xcbuild.section.md"
+            },
+            {
+              "file": "hooks/xfce4-dev-tools.section.md"
+            }
+          ]
+        },
+        {
+          "label": "Packages",
+          "id": "chap-packages",
+          "children": [
+            {
+              "file": "packages/index.md"
+            },
+            {
+              "file": "packages/citrix.section.md"
+            },
+            {
+              "file": "packages/darwin-builder.section.md"
+            },
+            {
+              "file": "packages/dlib.section.md"
+            },
+            {
+              "file": "packages/eclipse.section.md"
+            },
+            {
+              "file": "packages/elm.section.md"
+            },
+            {
+              "file": "packages/emacs.section.md"
+            },
+            {
+              "file": "packages/firefox.section.md"
+            },
+            {
+              "file": "packages/friction-graphics.section.md"
+            },
+            {
+              "file": "packages/fish.section.md"
+            },
+            {
+              "file": "packages/fuse.section.md"
+            },
+            {
+              "file": "packages/geant4.section.md"
+            },
+            {
+              "file": "packages/ibus.section.md"
+            },
+            {
+              "file": "packages/inkscape.section.md"
+            },
+            {
+              "file": "packages/kakoune.section.md"
+            },
+            {
+              "file": "packages/krita.section.md"
+            },
+            {
+              "file": "packages/linux.section.md"
+            },
+            {
+              "file": "packages/lhapdf.section.md"
+            },
+            {
+              "file": "packages/locales.section.md"
+            },
+            {
+              "file": "packages/etc-files.section.md"
+            },
+            {
+              "file": "packages/nginx.section.md"
+            },
+            {
+              "file": "packages/nrfutil.section.md"
+            },
+            {
+              "file": "packages/opengl.section.md"
+            },
+            {
+              "file": "packages/packer.section.md"
+            },
+            {
+              "file": "packages/shell-helpers.section.md"
+            },
+            {
+              "file": "packages/python-tree-sitter.section.md"
+            },
+            {
+              "label": "treefmt",
+              "id": "treefmt",
+              "children": [
+                {
+                  "file": "packages/treefmt.section.md"
+                },
+                {
+                  "file": "packages/treefmt-functions.section.md"
+                }
+              ]
+            },
+            {
+              "file": "packages/steam.section.md"
+            },
+            {
+              "file": "packages/cataclysm-dda.section.md"
+            },
+            {
+              "file": "packages/urxvt.section.md"
+            },
+            {
+              "file": "packages/vcpkg.section.md"
+            },
+            {
+              "file": "packages/weechat.section.md"
+            },
+            {
+              "file": "packages/uv.section.md"
+            },
+            {
+              "file": "packages/build-support.md"
+            }
+          ]
+        }
+      ]
+    },
+    {
+      "label": "Modules",
+      "id": "modules",
+      "children": [
+        {
+          "file": "modules/index.md"
+        },
+        {
+          "file": "modules/generic.chapter.md"
+        }
+      ]
+    },
+    {
+      "label": "Development of Nixpkgs",
+      "id": "part-development",
+      "children": [
+        {
+          "file": "development.md"
+        },
+        {
+          "file": "development/opening-issues.chapter.md"
+        }
+      ]
+    },
+    {
+      "label": "Contributing to Nixpkgs",
+      "id": "part-contributing",
+      "children": [
+        {
+          "file": "contributing.md"
+        },
+        {
+          "file": "contributing/quick-start.chapter.md"
+        },
+        {
+          "file": "contributing/coding-conventions.chapter.md"
+        },
+        {
+          "file": "contributing/submitting-changes.chapter.md"
+        },
+        {
+          "file": "contributing/vulnerability-roundup.chapter.md"
+        },
+        {
+          "file": "contributing/reviewing-contributions.chapter.md"
+        },
+        {
+          "file": "contributing/contributing-to-documentation.chapter.md"
+        }
+      ]
+    },
+    {
+      "label": "Interoperability Standards",
+      "id": "part-interoperability",
+      "children": [
+        {
+          "file": "interoperability.md"
+        },
+        {
+          "file": "interoperability/cyclonedx.md"
+        }
+      ]
+    },
+    {
+      "label": "Languages and frameworks",
+      "id": "chap-language-support",
+      "children": [
+        {
+          "file": "languages-frameworks/index.md"
+        },
+        {
+          "file": "languages-frameworks/agda.section.md"
+        },
+        {
+          "file": "languages-frameworks/android.section.md"
+        },
+        {
+          "file": "languages-frameworks/astal.section.md"
+        },
+        {
+          "file": "languages-frameworks/beam.section.md"
+        },
+        {
+          "file": "languages-frameworks/chicken.section.md"
+        },
+        {
+          "file": "languages-frameworks/cosmic.section.md"
+        },
+        {
+          "file": "languages-frameworks/crystal.section.md"
+        },
+        {
+          "file": "languages-frameworks/cuda.section.md"
+        },
+        {
+          "file": "languages-frameworks/cuelang.section.md"
+        },
+        {
+          "file": "languages-frameworks/dart.section.md"
+        },
+        {
+          "file": "languages-frameworks/dhall.section.md"
+        },
+        {
+          "file": "languages-frameworks/dlang.section.md"
+        },
+        {
+          "file": "languages-frameworks/dotnet.section.md"
+        },
+        {
+          "file": "languages-frameworks/emscripten.section.md"
+        },
+        {
+          "file": "languages-frameworks/factor.section.md"
+        },
+        {
+          "file": "languages-frameworks/gnome.section.md"
+        },
+        {
+          "file": "languages-frameworks/go.section.md"
+        },
+        {
+          "file": "languages-frameworks/gradle.section.md"
+        },
+        {
+          "file": "languages-frameworks/hare.section.md"
+        },
+        {
+          "file": "languages-frameworks/haskell.section.md"
+        },
+        {
+          "file": "languages-frameworks/hy.section.md"
+        },
+        {
+          "file": "languages-frameworks/idris.section.md"
+        },
+        {
+          "file": "languages-frameworks/idris2.section.md"
+        },
+        {
+          "file": "languages-frameworks/ios.section.md"
+        },
+        {
+          "file": "languages-frameworks/java.section.md"
+        },
+        {
+          "file": "languages-frameworks/javascript.section.md"
+        },
+        {
+          "file": "languages-frameworks/julia.section.md"
+        },
+        {
+          "file": "languages-frameworks/lean4.section.md"
+        },
+        {
+          "file": "languages-frameworks/lisp.section.md"
+        },
+        {
+          "file": "languages-frameworks/lua.section.md"
+        },
+        {
+          "file": "languages-frameworks/maven.section.md"
+        },
+        {
+          "file": "languages-frameworks/nim.section.md"
+        },
+        {
+          "file": "languages-frameworks/ocaml.section.md"
+        },
+        {
+          "file": "languages-frameworks/octave.section.md"
+        },
+        {
+          "file": "languages-frameworks/perl.section.md"
+        },
+        {
+          "file": "languages-frameworks/php.section.md"
+        },
+        {
+          "file": "languages-frameworks/pkg-config.section.md"
+        },
+        {
+          "file": "languages-frameworks/python.section.md"
+        },
+        {
+          "file": "languages-frameworks/qt.section.md"
+        },
+        {
+          "file": "languages-frameworks/r.section.md"
+        },
+        {
+          "file": "languages-frameworks/rocq.section.md"
+        },
+        {
+          "file": "languages-frameworks/ruby.section.md"
+        },
+        {
+          "file": "languages-frameworks/rust.section.md"
+        },
+        {
+          "file": "languages-frameworks/scheme.section.md"
+        },
+        {
+          "file": "languages-frameworks/swift.section.md"
+        },
+        {
+          "file": "languages-frameworks/tcl.section.md"
+        },
+        {
+          "file": "languages-frameworks/texlive.section.md"
+        },
+        {
+          "file": "languages-frameworks/typst.section.md"
+        },
+        {
+          "file": "languages-frameworks/vim.section.md"
+        },
+        {
+          "file": "languages-frameworks/neovim.section.md"
+        }
+      ]
+    }
+  ]
 }
diff --git a/doc/packages/index.md b/doc/packages/index.md
index fd7ca33cf037..04db3f8df545 100644
--- a/doc/packages/index.md
+++ b/doc/packages/index.md
@@ -1,39 +1,3 @@
 # Packages {#chap-packages}
 
 This chapter contains information about how to use and maintain the Nix expressions for a number of specific packages, such as the Linux kernel or X.org.
-
-```{=include=} sections
-citrix.section.md
-darwin-builder.section.md
-dlib.section.md
-eclipse.section.md
-elm.section.md
-emacs.section.md
-firefox.section.md
-friction-graphics.section.md
-fish.section.md
-fuse.section.md
-geant4.section.md
-ibus.section.md
-inkscape.section.md
-kakoune.section.md
-krita.section.md
-linux.section.md
-lhapdf.section.md
-locales.section.md
-etc-files.section.md
-nginx.section.md
-nrfutil.section.md
-opengl.section.md
-packer.section.md
-shell-helpers.section.md
-python-tree-sitter.section.md
-treefmt.section.md
-steam.section.md
-cataclysm-dda.section.md
-urxvt.section.md
-vcpkg.section.md
-weechat.section.md
-uv.section.md
-build-support.md
-```
diff --git a/doc/packages/treefmt.section.md b/doc/packages/treefmt.section.md
index fbf38f5eb821..16fb6c548bca 100644
--- a/doc/packages/treefmt.section.md
+++ b/doc/packages/treefmt.section.md
@@ -7,10 +7,6 @@ provides functions for configuring treefmt using the module system, which are [d
 
 Alternatively, treefmt can be configured using [treefmt-nix](https://github.com/numtide/treefmt-nix).
 
-```{=include=} sections auto-id-prefix=auto-generated-treefmt-functions
-treefmt-functions.section.md
-```
-
 ## Options Reference {#sec-treefmt-options-reference}
 
 The following attributes can be passed to [`withConfig`](#pkgs.treefmt.withConfig) or [`evalConfig`](#pkgs.treefmt.evalConfig):
@@ -20,4 +16,3 @@ id-prefix: opt-treefmt-
 list-id: configuration-variable-list
 source: ../treefmt-options.json
 ```
-
diff --git a/doc/stdenv.md b/doc/stdenv.md
index d49f7cb2d100..3a6dcb6034f3 100644
--- a/doc/stdenv.md
+++ b/doc/stdenv.md
@@ -1,10 +1 @@
 # Standard environment {#part-stdenv}
-
-```{=include=} chapters
-stdenv/stdenv.chapter.md
-stdenv/meta.chapter.md
-stdenv/passthru.chapter.md
-stdenv/multiple-output.chapter.md
-stdenv/cross-compilation.chapter.md
-stdenv/platform-notes.chapter.md
-```
diff --git a/doc/toolchains.md b/doc/toolchains.md
index 378f0b053c17..0e733b18c329 100644
--- a/doc/toolchains.md
+++ b/doc/toolchains.md
@@ -1,5 +1 @@
 # Toolchains {#part-toolchains}
-
-```{=include=} chapters
-toolchains/llvm.chapter.md
-```
diff --git a/doc/using-nixpkgs.md b/doc/using-nixpkgs.md
index a8546d0cc0f1..4cd4adcf3076 100644
--- a/doc/using-nixpkgs.md
+++ b/doc/using-nixpkgs.md
@@ -1,9 +1 @@
 # Using Nixpkgs {#part-using}
-
-```{=include=} chapters
-channels.chapter.md
-using/platform-support.chapter.md
-using/configuration.chapter.md
-using/overlays.chapter.md
-using/overrides.chapter.md
-```
