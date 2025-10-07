From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] languageMachines: add frog as reverse dependency test
Date: Tue, 07 Oct 2025 19:29:42 +0000
Message-ID: <449618.patch.a01dd8a9b2f2@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/a01dd8a9b2f24b0ed9396480880a9ed138f4ed5d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add frog to the test suite of its transitive dependencies within the
LanguageMachines ecosystem (ticcutils, libfolia, uctodata, ucto, timbl,
mbt, frogdata) to catch breakages early when these packages are updated.

timblserver is not included as it is not a dependency of frog.
---
 pkgs/by-name/fr/frogdata/package.nix  | 9 +++++++++
 pkgs/by-name/li/libfolia/package.nix  | 9 +++++++++
 pkgs/by-name/mb/mbt/package.nix       | 9 +++++++++
 pkgs/by-name/ti/ticcutils/package.nix | 9 +++++++++
 pkgs/by-name/ti/timbl/package.nix     | 9 +++++++++
 pkgs/by-name/uc/ucto/package.nix      | 9 +++++++++
 pkgs/by-name/uc/uctodata/package.nix  | 9 +++++++++
 7 files changed, 63 insertions(+)

diff --git a/pkgs/by-name/fr/frogdata/package.nix b/pkgs/by-name/fr/frogdata/package.nix
index 38700c13dcc1..65e1d95a75c4 100644
--- a/pkgs/by-name/fr/frogdata/package.nix
+++ b/pkgs/by-name/fr/frogdata/package.nix
@@ -7,6 +7,7 @@
   libtool,
   pkg-config,
   autoconf-archive,
+  frog,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,6 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      /**
+        Reverse dependencies. Does not respect overrides.
+      */
+      reverseDependencies = lib.recurseIntoAttrs {
+        inherit frog;
+      };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/li/libfolia/package.nix b/pkgs/by-name/li/libfolia/package.nix
index c2dc9b1417a6..a428f7e1d232 100644
--- a/pkgs/by-name/li/libfolia/package.nix
+++ b/pkgs/by-name/li/libfolia/package.nix
@@ -12,6 +12,7 @@
   bzip2,
   libtar,
   ticcutils,
+  frog,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      /**
+        Reverse dependencies. Does not respect overrides.
+      */
+      reverseDependencies = lib.recurseIntoAttrs {
+        inherit frog;
+      };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/mb/mbt/package.nix b/pkgs/by-name/mb/mbt/package.nix
index 5a5674c1ddb4..47ddf4d89956 100644
--- a/pkgs/by-name/mb/mbt/package.nix
+++ b/pkgs/by-name/mb/mbt/package.nix
@@ -12,6 +12,7 @@
   libxml2,
   ticcutils,
   timbl,
+  frog,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,6 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      /**
+        Reverse dependencies. Does not respect overrides.
+      */
+      reverseDependencies = lib.recurseIntoAttrs {
+        inherit frog;
+      };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/ti/ticcutils/package.nix b/pkgs/by-name/ti/ticcutils/package.nix
index 1ac4e9457bd2..e837355fc53a 100644
--- a/pkgs/by-name/ti/ticcutils/package.nix
+++ b/pkgs/by-name/ti/ticcutils/package.nix
@@ -11,6 +11,7 @@
   zlib,
   bzip2,
   libtar,
+  frog,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,6 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      /**
+        Reverse dependencies. Does not respect overrides.
+      */
+      reverseDependencies = lib.recurseIntoAttrs {
+        inherit frog;
+      };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/ti/timbl/package.nix b/pkgs/by-name/ti/timbl/package.nix
index 7a47a389d114..0322dff165d9 100644
--- a/pkgs/by-name/ti/timbl/package.nix
+++ b/pkgs/by-name/ti/timbl/package.nix
@@ -11,6 +11,7 @@
   bzip2,
   libtar,
   ticcutils,
+  frog,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,6 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      /**
+        Reverse dependencies. Does not respect overrides.
+      */
+      reverseDependencies = lib.recurseIntoAttrs {
+        inherit frog;
+      };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/uc/ucto/package.nix b/pkgs/by-name/uc/ucto/package.nix
index 84129a2e3cb0..69582342d2b3 100644
--- a/pkgs/by-name/uc/ucto/package.nix
+++ b/pkgs/by-name/uc/ucto/package.nix
@@ -14,6 +14,7 @@
   ticcutils,
   libfolia,
   uctodata,
+  frog,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,6 +56,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      /**
+        Reverse dependencies. Does not respect overrides.
+      */
+      reverseDependencies = lib.recurseIntoAttrs {
+        inherit frog;
+      };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/uc/uctodata/package.nix b/pkgs/by-name/uc/uctodata/package.nix
index d264d93df070..0824ec5b3bd7 100644
--- a/pkgs/by-name/uc/uctodata/package.nix
+++ b/pkgs/by-name/uc/uctodata/package.nix
@@ -7,6 +7,7 @@
   libtool,
   pkg-config,
   autoconf-archive,
+  frog,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,6 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      /**
+        Reverse dependencies. Does not respect overrides.
+      */
+      reverseDependencies = lib.recurseIntoAttrs {
+        inherit frog;
+      };
+    };
   };
 
   meta = with lib; {
