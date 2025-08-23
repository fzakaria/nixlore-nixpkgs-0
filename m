From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucap: replace `fetchFromSavannah` with `fetchgit`; update links
Date: Sat, 23 Aug 2025 00:04:04 +0000
Message-ID: <436021.patch.f9a2a2c48f0f@nixpkgs.nixlore.dev>
In-Reply-To: <436021@nixpkgs.nixlore.dev>
References: <436021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436021/commits/f9a2a2c48f0f7b71a28e57ecbcf97ff0f4c0a5db
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucap/modelgen-verilog.nix |  9 ++++-----
 pkgs/by-name/gn/gnucap/package.nix          | 10 +++++-----
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
index d0537e3e10fc..54e74d3c7d72 100644
--- a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
+++ b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromSavannah,
+  fetchgit,
   gnucap,
   installShellFiles,
   lib,
@@ -10,9 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gnucap-modelgen-verilog";
   version = "20240220";
 
-  src = fetchFromSavannah {
-    repo = "gnucap/gnucap-modelgen-verilog";
-    rev = finalAttrs.version;
+  src = fetchgit {
+    url = "https://https.git.savannah.gnu.org/git/gnucap/gnucap-modelgen-verilog.git";
+    tag = finalAttrs.version;
     hash = "sha256-hDH+aUuCjr5JK2UOy1diNXJaqt6Lrw4GgiiZmQ/SaQs=";
   };
 
@@ -38,7 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "gnucap modelgen to preprocess, parse and dump vams files";
     homepage = "http://www.gnucap.org/";
-    changelog = "https://git.savannah.gnu.org/cgit/gnucap.git/plain/NEWS?h=v${finalAttrs.version}";
     mainProgram = "gnucap-mg-vams";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/gn/gnucap/package.nix b/pkgs/by-name/gn/gnucap/package.nix
index 61a307422cce..056aac1fb914 100644
--- a/pkgs/by-name/gn/gnucap/package.nix
+++ b/pkgs/by-name/gn/gnucap/package.nix
@@ -1,6 +1,6 @@
 {
   callPackage,
-  fetchFromSavannah,
+  fetchgit,
   installShellFiles,
   lib,
   readline,
@@ -14,9 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gnucap";
   version = "20240220";
 
-  src = fetchFromSavannah {
-    repo = "gnucap";
-    rev = finalAttrs.version;
+  src = fetchgit {
+    url = "https://https.git.savannah.gnu.org/git/gnucap.git";
+    tag = finalAttrs.version;
     hash = "sha256-aZMiNKwI6eQZAxlF/+GoJhKczohgGwZ0/Wgpv3+AhYY=";
   };
 
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
       It performs nonlinear dc and transient analyses, fourier analysis, and ac analysis.
     '';
     homepage = "http://www.gnucap.org/";
-    changelog = "https://git.savannah.gnu.org/gitweb/?p=gnucap.git;a=blob;f=NEWS";
+    changelog = "https://gitweb.git.savannah.gnu.org/gitweb/?p=gnucap.git;a=blob;f=NEWS";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # Relies on LD_LIBRARY_PATH
