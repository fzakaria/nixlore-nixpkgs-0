From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/59] octavePackages.splines: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:13 +0000
Message-ID: <508480.patch.20ab504ee85f@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/20ab504ee85f240e0a822ed186297f3d5e7c2b64
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sp/splines/package.nix            | 25 +++++++++++++++++++
 .../octave-modules/splines/default.nix        | 25 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/sp/splines/package.nix
 delete mode 100644 pkgs/development/octave-modules/splines/default.nix

diff --git a/pkgs/development/octave-modules/by-name/sp/splines/package.nix b/pkgs/development/octave-modules/by-name/sp/splines/package.nix
new file mode 100644
index 000000000000..be6abc12e83c
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/sp/splines/package.nix
@@ -0,0 +1,25 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "splines";
+  version = "1.3.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-r4hod3l8OpyKNs59lGE8EFn3n6tIg0KeezKjsB4D16Y=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/splines/";
+    license = with lib.licenses; [
+      gpl3Plus
+      publicDomain
+    ];
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Additional spline functions";
+  };
+}
diff --git a/pkgs/development/octave-modules/splines/default.nix b/pkgs/development/octave-modules/splines/default.nix
deleted file mode 100644
index be6abc12e83c..000000000000
--- a/pkgs/development/octave-modules/splines/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "splines";
-  version = "1.3.5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-r4hod3l8OpyKNs59lGE8EFn3n6tIg0KeezKjsB4D16Y=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/splines/";
-    license = with lib.licenses; [
-      gpl3Plus
-      publicDomain
-    ];
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Additional spline functions";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 4a4b222552c7..ca4fede5952b 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      splines = callPackage ../development/octave-modules/splines { };
-
       statistics = callPackage ../development/octave-modules/statistics { };
 
       strings = callPackage ../development/octave-modules/strings { };
