From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/59] octavePackages.fuzzy-logic-toolkit: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:41 +0000
Message-ID: <508480.patch.e4788f8614e9@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/e4788f8614e942c397da66b22f2a597009fbcc97
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fu/fuzzy-logic-toolkit/package.nix        | 24 +++++++++++++++++++
 .../fuzzy-logic-toolkit/default.nix           | 24 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 24 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/fu/fuzzy-logic-toolkit/package.nix
 delete mode 100644 pkgs/development/octave-modules/fuzzy-logic-toolkit/default.nix

diff --git a/pkgs/development/octave-modules/by-name/fu/fuzzy-logic-toolkit/package.nix b/pkgs/development/octave-modules/by-name/fu/fuzzy-logic-toolkit/package.nix
new file mode 100644
index 000000000000..1541c1140bad
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/fu/fuzzy-logic-toolkit/package.nix
@@ -0,0 +1,24 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+}:
+
+buildOctavePackage rec {
+  pname = "fuzzy-logic-toolkit";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "lmarkowsky";
+    repo = "fuzzy-logic-toolkit";
+    tag = version;
+    sha256 = "sha256-cNzUjhJgx6SVfy8QrKUr02HvNsAh5ItQN3+hapA5eq0=";
+  };
+
+  meta = {
+    homepage = "https://github.com/lmarkowsky/fuzzy-logic-toolkit";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Mostly MATLAB-compatible fuzzy logic toolkit for Octave";
+  };
+}
diff --git a/pkgs/development/octave-modules/fuzzy-logic-toolkit/default.nix b/pkgs/development/octave-modules/fuzzy-logic-toolkit/default.nix
deleted file mode 100644
index 1541c1140bad..000000000000
--- a/pkgs/development/octave-modules/fuzzy-logic-toolkit/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-}:
-
-buildOctavePackage rec {
-  pname = "fuzzy-logic-toolkit";
-  version = "0.6.2";
-
-  src = fetchFromGitHub {
-    owner = "lmarkowsky";
-    repo = "fuzzy-logic-toolkit";
-    tag = version;
-    sha256 = "sha256-cNzUjhJgx6SVfy8QrKUr02HvNsAh5ItQN3+hapA5eq0=";
-  };
-
-  meta = {
-    homepage = "https://github.com/lmarkowsky/fuzzy-logic-toolkit";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Mostly MATLAB-compatible fuzzy logic toolkit for Octave";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index d2b13de54b30..7b5759a15d61 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      fuzzy-logic-toolkit = callPackage ../development/octave-modules/fuzzy-logic-toolkit { };
-
       ga = callPackage ../development/octave-modules/ga { };
 
       general = callPackage ../development/octave-modules/general {
