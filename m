From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/59] octavePackages.ga: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:42 +0000
Message-ID: <508480.patch.8c0caf57f778@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/8c0caf57f778f400af4dd0ab7f491bb52953f73d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/ga/ga/package.nix  | 22 +++++++++++++++++++
 .../development/octave-modules/ga/default.nix | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ga/ga/package.nix
 delete mode 100644 pkgs/development/octave-modules/ga/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ga/ga/package.nix b/pkgs/development/octave-modules/by-name/ga/ga/package.nix
new file mode 100644
index 000000000000..3d50393a4ebc
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ga/ga/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "ga";
+  version = "0.10.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-hsrjh2rZFhP6WA+qaKjiGfJkDtT2nTlXlKr3jAJ5Y44=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/ga/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Genetic optimization code";
+  };
+}
diff --git a/pkgs/development/octave-modules/ga/default.nix b/pkgs/development/octave-modules/ga/default.nix
deleted file mode 100644
index 3d50393a4ebc..000000000000
--- a/pkgs/development/octave-modules/ga/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "ga";
-  version = "0.10.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-hsrjh2rZFhP6WA+qaKjiGfJkDtT2nTlXlKr3jAJ5Y44=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/ga/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Genetic optimization code";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 7b5759a15d61..114f42273fe6 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      ga = callPackage ../development/octave-modules/ga { };
-
       general = callPackage ../development/octave-modules/general {
         nettle = pkgs.nettle;
       };
