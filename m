From: "Robin Heggelund Hansen" <git@heghan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gren: 0.6.1 -> 0.6.2
Date: Mon, 04 Aug 2025 20:21:01 +0000
Message-ID: <431013.patch.6d49ba185f01@nixpkgs.nixlore.dev>
In-Reply-To: <431013@nixpkgs.nixlore.dev>
References: <431013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431013/commits/6d49ba185f01c08a1bf525fab68b05c05164ae99
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gren/generated-backend-package.nix | 6 +++---
 pkgs/by-name/gr/gren/package.nix                   | 7 ++++---
 pkgs/by-name/gr/gren/update.sh                     | 6 +++++-
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gr/gren/generated-backend-package.nix b/pkgs/by-name/gr/gren/generated-backend-package.nix
index 8fe55f83067f..b3fdc1c49d84 100644
--- a/pkgs/by-name/gr/gren/generated-backend-package.nix
+++ b/pkgs/by-name/gr/gren/generated-backend-package.nix
@@ -29,11 +29,11 @@
 }:
 mkDerivation {
   pname = "gren";
-  version = "0.6.1";
+  version = "0.6.2";
   src = fetchgit {
     url = "https://github.com/gren-lang/compiler.git";
-    sha256 = "0h7mm3y62l3j190sd25db4bifp65xmyc4rc16jhyphp6yzyjcpcl";
-    rev = "b54f0343c8015c777e4fbb74e843181e6f3cb214";
+    sha256 = "1c0fcdc87nmm26hk6c1k4djdk7ld9488fldx8mhwayqfsx0v2d3x";
+    rev = "0343e77040f97864e5eb9790dd9ba0bb5fe1d6ee";
     fetchSubmodules = true;
   };
   isLibrary = false;
diff --git a/pkgs/by-name/gr/gren/package.nix b/pkgs/by-name/gr/gren/package.nix
index d22c8ea76703..bd04a32e701f 100644
--- a/pkgs/by-name/gr/gren/package.nix
+++ b/pkgs/by-name/gr/gren/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gren";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "gren-lang";
     repo = "compiler";
     tag = finalAttrs.version;
-    hash = "sha256-lF0m/ffmwuuhNIFlwnztxVwXF1mtiKZBCnJQYfyo9UA=";
+    hash = "sha256-fTSxQdcOe8VhRb1RhxBJjZ7ZZCMzMDOhEbXag1hjDrA=";
   };
 
   buildInputs = [
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/gren";
   versionCheckProgramArg = "--version";
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Compiler for the Gren programming language";
+    description = "Programming language for simple and correct applications";
     homepage = "https://gren-lang.org";
     license = lib.licenses.bsd3;
     mainProgram = "gren";
diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
index 6fa8db7cba0c..5c79129f4058 100755
--- a/pkgs/by-name/gr/gren/update.sh
+++ b/pkgs/by-name/gr/gren/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style
+#!nix-shell -i bash -p cabal2nix curl jq nix-update nixfmt-rfc-style
 
 set -euo pipefail
 
@@ -22,3 +22,7 @@ cabal2nix 'https://github.com/gren-lang/compiler.git' --revision "${latest_versi
 nixfmt "${backend_derivation_file}"
 
 echo 'Finished backend generation.'
+
+echo "Updating frontend to version ${latest_version}"
+
+nix-update gren --version "${latest_version}"
