From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] orca: 50.2 -> 51.rc
Date: Thu, 03 Sep 2026 11:49:30 +0000
Message-ID: <559510.patch.fa1beb020a21@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/fa1beb020a217167f234c69e4ac98655c669039e
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/orca/-/compare/50.2...51.rc
---
 pkgs/by-name/or/orca/fix-mock-typing.patch | 64 ---------------
 pkgs/by-name/or/orca/package.nix           | 93 +++++++++++-----------
 2 files changed, 48 insertions(+), 109 deletions(-)
 delete mode 100644 pkgs/by-name/or/orca/fix-mock-typing.patch

diff --git a/pkgs/by-name/or/orca/fix-mock-typing.patch b/pkgs/by-name/or/orca/fix-mock-typing.patch
deleted file mode 100644
index 87a63ece07af..000000000000
--- a/pkgs/by-name/or/orca/fix-mock-typing.patch
+++ /dev/null
@@ -1,64 +0,0 @@
-diff --git a/tests/unit_tests/test_dbus_service.py b/tests/unit_tests/test_dbus_service.py
-index bf8cab8a7..0db3afd60 100644
---- a/tests/unit_tests/test_dbus_service.py
-+++ b/tests/unit_tests/test_dbus_service.py
-@@ -59,6 +59,7 @@ class TestDBusService:
-         external_modules = [
-             "gi",
-             "gi.repository",
-+            "gi.repository.Atspi",
-             "dasbus",
-             "dasbus.connection",
-             "dasbus.error",
-@@ -96,8 +97,16 @@ class TestDBusService:
-                 """Unpack the variant value."""
-                 return self._value
- 
--        essential_modules["gi.repository"].GLib = test_context.Mock()
--        essential_modules["gi.repository"].GLib.Variant = MockGLibVariant
-+        gi_repository_mock = essential_modules["gi.repository"]
-+        gi_repository_mock.GLib = test_context.Mock()
-+        gi_repository_mock.GLib.Variant = MockGLibVariant
-+
-+        class Fake():
-+            pass
-+
-+        atspi_mock = essential_modules["gi.repository.Atspi"]
-+        atspi_mock.Accessible = Fake
-+        gi_repository_mock.Atspi = atspi_mock
- 
-         class MockPublishable:
-             """Mock Publishable base class for inheritance."""
-
-
-Taken from https://gitlab.gnome.org/GNOME/orca/-/commit/20340d2075a34721aa6af46507d02525f3eac5f5
-
-diff --git a/src/orca/ax_utilities_application.py b/src/orca/ax_utilities_application.py
-index 2edcabf11..d59b8ae9e 100644
---- a/src/orca/ax_utilities_application.py
-+++ b/src/orca/ax_utilities_application.py
-@@ -21,6 +21,7 @@
- 
- """Utilities for accessible applications."""
- 
-+from __future__ import annotations
- import gi
- 
- gi.require_version("Atspi", "2.0")
-
-
-Taken from https://gitlab.gnome.org/GNOME/orca/-/commit/6c18ba002c6fac3fb80a10791b0daab6ea85f072
-
-diff --git a/src/orca/ax_event_synthesizer.py b/src/orca/ax_event_synthesizer.py
-index 4b999ef75..cb0f0e31a 100644
---- a/src/orca/ax_event_synthesizer.py
-+++ b/src/orca/ax_event_synthesizer.py
-@@ -22,6 +22,8 @@
- 
- """Provides support for synthesizing accessible input events."""
- 
-+from __future__ import annotations
-+
- import gi
- 
- gi.require_version("Atspi", "2.0")
diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 4b738cb46d0d..585a3dd72a10 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -4,7 +4,6 @@
   buildPackages,
   pkg-config,
   fetchurl,
-  fetchpatch,
   meson,
   ninja,
   wrapGAppsHook3,
@@ -21,70 +20,47 @@
   dbus,
   xkbcomp,
   procps,
+  cargo,
+  rustc,
+  rustPlatform,
   gsettings-desktop-schemas,
   speechd-minimal,
   brltty,
   liblouis,
   gst_all_1,
+  common-updater-scripts,
+  _experimental-update-script-combinators,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "orca";
-  version = "50.2";
+  version = "51.rc";
 
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://gnome/sources/orca/${lib.versions.major finalAttrs.version}/orca-${finalAttrs.version}.tar.xz";
-    hash = "sha256-BxRCHN6OxLr0fxjktKErTlxKPP47FhVp4HD+A3cT/QQ=";
+    hash = "sha256-8FQ7jmOEBLnrIxSNJGL/bUKELwPw74C0MRyeXzpfl38=";
   };
 
   patches = [
-    # Avoid running `cat` and `grep` subshells.
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/orca/-/commit/8f47283da2da7a7d34e769d9c129152decf632cb.patch";
-      hash = "sha256-ts/ZCgEaTrnmMM1cUFJB2rDW9icMoi4jV34psD0IDCc=";
-    })
-
-    # Required for fix-paths.patch to apply.
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/orca/-/commit/a7b10302b9ff9145a98cb3626f2488d15c558d3e.patch";
-      hash = "sha256-lacy9vIyM3n84s+tbYvAUBKWCT+4nlI9uPVl7UPVS74=";
-      includes = [
-        "src/orca/orca_modifier_manager.py"
-      ];
-    })
-
-    # Fix tests on Python < 3.15
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/orca/-/commit/6c18ba002c6fac3fb80a10791b0daab6ea85f072.patch";
-      hash = "sha256-jTwVN0hPkead7PiVo/KEUrP04XU/05LXnXutvVmyecc=";
-      excludes = [
-        # These do not apply, fixed in fix-mock-typing.patch
-        "src/orca/ax_event_synthesizer.py"
-        "tests/unit_tests/test_flat_review_presenter.py"
-      ];
-    })
-
-    # Fix more tests on Python < 3.15
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/orca/-/commit/0a1271f0d6ed6f6d73d41b227a9f6d84d994c154.patch";
-      hash = "sha256-ry8fmzUjtHR8/0UpB/zXuv6RYDS8z6fWRdb9eci6nLY=";
-      includes = [
-        "src/orca/sound.py"
-      ];
-    })
-
-    # Fix more tests on Python < 3.15
-    # https://gitlab.gnome.org/GNOME/orca/-/work_items/729
-    ./fix-mock-typing.patch
-
     (replaceVars ./fix-paths.patch {
       pgrep = "${procps}/bin/pgrep";
       xkbcomp = "${xkbcomp}/bin/xkbcomp";
     })
   ];
 
+  cargoRoot = "subprojects/mathcat-py";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      src
+      pname
+      version
+      cargoRoot
+      ;
+    hash = "sha256-XxdIfDqb/0eoB3dOHbBW104yxkiCX6oKnvOTqCALBvg=";
+  };
+
   # needed for cross-compilation
   depsBuildBuild = [ pkg-config ];
 
@@ -98,6 +74,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ninja
     wrapGAppsHook3
     pkg-config
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
     gettext
     yelp-tools
     itstool
@@ -165,9 +144,33 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "orca";
-    };
+    updateScript =
+      let
+        updateSource = gnome.updateScript {
+          packageName = "orca";
+        };
+
+        updateLockfile = {
+          command = [
+            "sh"
+            "-c"
+            ''
+              PATH=${
+                lib.makeBinPath [
+                  common-updater-scripts
+                ]
+              }
+              update-source-version orca --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
+            ''
+          ];
+          # Experimental feature: do not copy!
+          supportedFeatures = [ "silent" ];
+        };
+      in
+      _experimental-update-script-combinators.sequence [
+        updateSource
+        updateLockfile
+      ];
   };
 
   meta = {
