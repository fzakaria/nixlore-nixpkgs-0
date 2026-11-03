From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ninja: add ninjaMinimal variant
Date: Tue, 03 Nov 2026 16:22:22 +0000
Message-ID: <582739.patch.e27fc9c983c1@nixpkgs.nixlore.dev>
In-Reply-To: <582739@nixpkgs.nixlore.dev>
References: <582739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582739/commits/e27fc9c983c1f99c39c5d7f603b4a9b35211cd31
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/ninja/package.nix | 33 ++++++++++++++++++++++++-------
 pkgs/top-level/all-packages.nix   |  4 ++++
 2 files changed, 30 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
index 39a2ada4da2a..9a4938886824 100644
--- a/pkgs/by-name/ni/ninja/package.nix
+++ b/pkgs/by-name/ni/ninja/package.nix
@@ -3,17 +3,24 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
+  installShellFiles,
+  python3Minimal,
+  buildPackages,
+
+  minimal ? false,
+  re2c,
+
+  buildDocs ? !minimal,
   asciidoc,
   docbook_xml_dtd_45,
   docbook_xsl,
-  installShellFiles,
   libxslt,
-  python3,
-  re2c,
-  buildPackages,
-  buildDocs ? true,
+
   nix-update-script,
   ninjaRelease ? "latest",
+
+  # for passthru.tests
+  ninjaMinimal,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,11 +47,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  disallowedReferences = [
+    python3Minimal
+  ];
+
   nativeBuildInputs = [
-    python3
-    re2c
+    python3Minimal
     installShellFiles
   ]
+  ++ lib.optionals (!minimal) [
+    # used to regenerate src/depfile_parser.cc src/lexer.cc
+    # optional since upstream ships generated files
+    re2c
+  ]
   ++ lib.optionals buildDocs [
     asciidoc
     docbook_xml_dtd_45
@@ -116,6 +131,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  passthru.tests = {
+    inherit ninjaMinimal;
+  };
+
   __structuredAttrs = true;
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c191a4bd1d7..dcfbdb6c238d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4971,6 +4971,10 @@ with pkgs;
     _7zz = _7zz-rar;
   };
 
+  ninjaMinimal = ninja.override {
+    minimal = true;
+  };
+
   nwjs-sdk = nwjs.override {
     sdk = true;
   };
