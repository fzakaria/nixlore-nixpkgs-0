From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvarlink: 24 -> 24.0.1
Date: Mon, 16 Mar 2026 11:46:00 +0000
Message-ID: <500379.patch.a2dbc325559f@nixpkgs.nixlore.dev>
In-Reply-To: <500379@nixpkgs.nixlore.dev>
References: <500379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500379/commits/a2dbc325559fb7a05f42476a5ca7ff69381b6270
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://www.github.com/varlink/libvarlink/compare/24...v24.0.1
---
 pkgs/by-name/li/libvarlink/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvarlink/package.nix b/pkgs/by-name/li/libvarlink/package.nix
index 053f6b84d45c..657aafaca699 100644
--- a/pkgs/by-name/li/libvarlink/package.nix
+++ b/pkgs/by-name/li/libvarlink/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvarlink";
-  version = "24";
+  version = "24.0.1";
 
   src = fetchFromGitHub {
     owner = "varlink";
     repo = "libvarlink";
-    rev = finalAttrs.version;
-    sha256 = "sha256-/BWbbDFLxa1da5ewrt3DG/+096dZ+s6p8VdcRGDiEiU=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-MO5wfmPAm90AD+Y+vYqZynB4A18/XtJ1cys+lIIwbTY=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace 'assert(setlocale(LC_NUMERIC, "de_DE.UTF-8") != 0);' ""
 
     patchShebangs lib/test-symbols.sh varlink-wrapper.py
+
+    # They forgot to update the version
+    substituteInPlace meson.build \
+      --replace-fail "24.0.0" "${finalAttrs.version}"
   '';
 
   doCheck = true;
