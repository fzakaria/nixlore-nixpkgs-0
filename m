From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/59] octavePackages.fpl: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:40 +0000
Message-ID: <508480.patch.19232adffe85@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/19232adffe85b101d9d086a3dc78f42ba122103a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/fp/fpl/package.nix | 22 +++++++++++++++++++
 .../octave-modules/fpl/default.nix            | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/fp/fpl/package.nix
 delete mode 100644 pkgs/development/octave-modules/fpl/default.nix

diff --git a/pkgs/development/octave-modules/by-name/fp/fpl/package.nix b/pkgs/development/octave-modules/by-name/fp/fpl/package.nix
new file mode 100644
index 000000000000..b52803cbb2eb
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/fp/fpl/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "fpl";
+  version = "1.3.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "0cbpahn9flrv9ppp5xakhwh8vyyy7wzlsz22i3s93yqg9q2bh4ys";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/fpl/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Collection of routines to export data produced by Finite Elements or Finite Volume Simulations in formats used by some visualization programs";
+  };
+}
diff --git a/pkgs/development/octave-modules/fpl/default.nix b/pkgs/development/octave-modules/fpl/default.nix
deleted file mode 100644
index b52803cbb2eb..000000000000
--- a/pkgs/development/octave-modules/fpl/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "fpl";
-  version = "1.3.5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "0cbpahn9flrv9ppp5xakhwh8vyyy7wzlsz22i3s93yqg9q2bh4ys";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/fpl/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Collection of routines to export data produced by Finite Elements or Finite Volume Simulations in formats used by some visualization programs";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 147a013ef5bb..d2b13de54b30 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      fpl = callPackage ../development/octave-modules/fpl { };
-
       fuzzy-logic-toolkit = callPackage ../development/octave-modules/fuzzy-logic-toolkit { };
 
       ga = callPackage ../development/octave-modules/ga { };
