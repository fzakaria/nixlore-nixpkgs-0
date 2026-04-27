From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] attemptoClex: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:06 +0000
Message-ID: <514031.patch.a35ae1df18d1@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/a35ae1df18d1eefea4da5b45a859e4d5ae3c06cd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ape/clex.nix      | 30 ------------------------
 pkgs/by-name/at/attemptoClex/package.nix | 30 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  1 -
 3 files changed, 30 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/applications/misc/ape/clex.nix
 create mode 100644 pkgs/by-name/at/attemptoClex/package.nix

diff --git a/pkgs/applications/misc/ape/clex.nix b/pkgs/applications/misc/ape/clex.nix
deleted file mode 100644
index b8ecc586be7c..000000000000
--- a/pkgs/applications/misc/ape/clex.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "attempto-clex";
-  version = "6.5-090528";
-
-  src = fetchFromGitHub {
-    owner = "Attempto";
-    repo = "Clex";
-    tag = finalAttrs.version;
-    hash = "sha256-Oa1AMBaYpjd+U2k9lBnou4+4IgBwU8fojJ8bY9tf9ZE=";
-  };
-
-  installPhase = ''
-    mkdir -p $out
-    cp clex_lexicon.pl $out
-  '';
-
-  meta = {
-    description = "Large lexicon for APE (~100,000 entries)";
-    homepage = "https://github.com/Attempto/Clex";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ yrashk ];
-  };
-})
diff --git a/pkgs/by-name/at/attemptoClex/package.nix b/pkgs/by-name/at/attemptoClex/package.nix
new file mode 100644
index 000000000000..b8ecc586be7c
--- /dev/null
+++ b/pkgs/by-name/at/attemptoClex/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "attempto-clex";
+  version = "6.5-090528";
+
+  src = fetchFromGitHub {
+    owner = "Attempto";
+    repo = "Clex";
+    tag = finalAttrs.version;
+    hash = "sha256-Oa1AMBaYpjd+U2k9lBnou4+4IgBwU8fojJ8bY9tf9ZE=";
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    cp clex_lexicon.pl $out
+  '';
+
+  meta = {
+    description = "Large lexicon for APE (~100,000 entries)";
+    homepage = "https://github.com/Attempto/Clex";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ yrashk ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36e4f451ece3..abcab84e7a1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11588,7 +11588,6 @@ with pkgs;
   xml2rfc = with python3Packages; toPythonApplication xml2rfc;
 
   ape = callPackage ../applications/misc/ape { };
-  attemptoClex = callPackage ../applications/misc/ape/clex.nix { };
   apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
 
   # Unix tools
