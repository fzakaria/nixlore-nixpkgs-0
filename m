From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teyjus: migrate to by-name
Date: Thu, 19 Nov 2026 22:38:37 +0000
Message-ID: <590641.patch.9c38822b1899@nixpkgs.nixlore.dev>
In-Reply-To: <590641@nixpkgs.nixlore.dev>
References: <590641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590641/commits/9c38822b18994cfb1fb2d0eca7bb69f9e1eafc5c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teyjus/package.nix            | 44 +++++++++++++++++++
 pkgs/development/compilers/teyjus/default.nix | 40 -----------------
 pkgs/top-level/all-packages.nix               |  5 ---
 3 files changed, 44 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/te/teyjus/package.nix
 delete mode 100644 pkgs/development/compilers/teyjus/default.nix

diff --git a/pkgs/by-name/te/teyjus/package.nix b/pkgs/by-name/te/teyjus/package.nix
new file mode 100644
index 000000000000..cd9b6a863cbc
--- /dev/null
+++ b/pkgs/by-name/te/teyjus/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocaml-ng,
+  gcc14Stdenv,
+  flex,
+  bison,
+}:
+
+let
+  inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
+  stdenv = gcc14Stdenv;
+in
+(buildDunePackage.override { inherit stdenv; }) (finalAttrs: {
+  pname = "teyjus";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "teyjus";
+    repo = "teyjus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N4XKDd0NFr501PYUdb7PM2sWh0uD1/SUFXoMr10f064=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    flex
+    bison
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Efficient implementation of the Lambda Prolog language";
+    homepage = "https://github.com/teyjus/teyjus";
+    changelog = "https://github.com/teyjus/teyjus/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.bcdarwin ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/compilers/teyjus/default.nix b/pkgs/development/compilers/teyjus/default.nix
deleted file mode 100644
index 813a4d751bfc..000000000000
--- a/pkgs/development/compilers/teyjus/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildDunePackage,
-  stdenv,
-  flex,
-  bison,
-}:
-
-(buildDunePackage.override { inherit stdenv; }) (finalAttrs: {
-  pname = "teyjus";
-  version = "2.1.1";
-
-  src = fetchFromGitHub {
-    owner = "teyjus";
-    repo = "teyjus";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-N4XKDd0NFr501PYUdb7PM2sWh0uD1/SUFXoMr10f064=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    flex
-    bison
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  doCheck = true;
-
-  meta = {
-    description = "Efficient implementation of the Lambda Prolog language";
-    homepage = "https://github.com/teyjus/teyjus";
-    changelog = "https://github.com/teyjus/teyjus/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.bcdarwin ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 901036b7eb87..53dacb1be9bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3795,11 +3795,6 @@ with pkgs;
 
   swi-prolog-gui = swi-prolog.override { withGui = true; };
 
-  teyjus = callPackage ../development/compilers/teyjus {
-    inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
-    stdenv = gcc14Stdenv;
-  };
-
   vcard = python3Packages.toPythonApplication python3Packages.vcard;
 
   inherit (callPackage ../development/compilers/vala { })
