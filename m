From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] attempto-clex: migrate to by-name
Date: Mon, 08 Jun 2026 00:19:33 +0000
Message-ID: <529333.patch.8438e7f8db12@nixpkgs.nixlore.dev>
In-Reply-To: <529333@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333/commits/8438e7f8db1205b30aacff3627b829128cd818b2
X-GitHub-Login: GraysonTinker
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
index a1876b6c0d28..53c013e054be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11343,7 +11343,6 @@ with pkgs;
   xml2rfc = with python3Packages; toPythonApplication xml2rfc;
 
   ape = callPackage ../applications/misc/ape { };
-  attemptoClex = callPackage ../applications/misc/ape/clex.nix { };
   apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
 
   # Unix tools
