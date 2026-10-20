From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plover_5: simplify qt6 overriding
Date: Tue, 20 Oct 2026 05:08:36 +0000
Message-ID: <576241.patch.b18a4f1d32db@nixpkgs.nixlore.dev>
In-Reply-To: <576241@nixpkgs.nixlore.dev>
References: <576241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576241/commits/b18a4f1d32db100160c6fa0e0936aea4a05ca11d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md         |  3 +++
 pkgs/development/python-modules/plover/5.nix | 10 ++++------
 pkgs/top-level/python-packages.nix           |  4 +---
 3 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 428205306995..62eb083d2b18 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -117,6 +117,9 @@
 
 - `jmtpfs` has been removed due to lack of maintenance and fuse3 support.
 
+- `python3Packages.plover_5`'s `<pkg>.override` interface is changed to take `qt6` from `python3Packages` instead of taking separate packages from `pkgs.qt6`.
+  To override packages under `qt6`, use `qt6.overrideScope`.
+
 - `python3Packages.tensorflow-build` and `libtensorflow` have been removed, as they had been broken for years. Use `python3Packages.tensorflow` (`tensorflow-bin`) instead. The `withTensorflow` options of `ffmpeg` and `snips-sh` have been removed accordingly.
 
 - `postgresqlPackages.anonymizer` has been updated from 2.4.1 to 3.2.2. The extension must be dropped and recreated, and masking no longer runs as a superuser. See the [upgrade notes](https://postgresql-anonymizer.readthedocs.io/en/stable/UPGRADE/) for details. `pg-dump-anon` has been removed as it was removed upstream. Use `pg_dump` with a masked role instead.
diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
index 8b5dbe59acf4..f1f70f4d559c 100644
--- a/pkgs/development/python-modules/plover/5.nix
+++ b/pkgs/development/python-modules/plover/5.nix
@@ -26,9 +26,7 @@
   wcwidth,
   wheel,
   python-xlib,
-  qtbase,
-  qtsvg,
-  wrapQtAppsHook,
+  qt6,
   hidapi,
   xkbcommon,
   pyobjc-framework-Quartz,
@@ -123,12 +121,12 @@ buildPythonPackage (finalAttrs: {
     ];
   };
   nativeBuildInputs = [
-    wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qtbase
-    qtsvg
+    qt6.qtbase
+    qt6.qtsvg
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccf618720422..1648f9e9c457 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13816,9 +13816,7 @@ self: super: with self; {
     inherit (pkgs.libsForQt5) wrapQtAppsHook;
   };
 
-  plover_5 = callPackage ../development/python-modules/plover/5.nix {
-    inherit (pkgs.qt6) qtbase wrapQtAppsHook qtsvg;
-  };
+  plover_5 = callPackage ../development/python-modules/plover/5.nix { };
 
   pluggy = callPackage ../development/python-modules/pluggy { };
 
