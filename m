From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typ2docx: migrate to finalAttrs
Date: Thu, 12 Nov 2026 18:49:27 +0000
Message-ID: <587309.patch.c74c458a9be9@nixpkgs.nixlore.dev>
In-Reply-To: <587309@nixpkgs.nixlore.dev>
References: <587309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587309/commits/c74c458a9be9fb95e7beac7bd368299ad4330c07
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typ2docx/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ty/typ2docx/package.nix b/pkgs/by-name/ty/typ2docx/package.nix
index 52db73ed4c2e..174907362e0a 100644
--- a/pkgs/by-name/ty/typ2docx/package.nix
+++ b/pkgs/by-name/ty/typ2docx/package.nix
@@ -10,7 +10,7 @@
 
   pandoc,
 }:
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "typ2docx";
   version = "0.8.0";
   pyproject = true;
@@ -18,17 +18,17 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "sghng";
     repo = "typ2docx";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8Jb13qiS+dpyfJS4m2T6STzORs1VzRKwC8GGgEwiVtU=";
   };
 
   lockFile = fetchurl {
-    url = "https://github.com/sghng/typ2docx/releases/download/v${version}/Cargo.lock";
+    url = "https://github.com/sghng/typ2docx/releases/download/v${finalAttrs.version}/Cargo.lock";
     hash = "sha256-irWv7+uqNyyq42JVLSy9WQz78ynYVsYuQ8fk5nardWw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit
+    inherit (finalAttrs)
       pname
       version
       src
@@ -38,7 +38,7 @@ python3Packages.buildPythonApplication rec {
   };
 
   postPatch = ''
-    ln -s ${lockFile} Cargo.lock
+    ln -s ${finalAttrs.lockFile} Cargo.lock
   '';
 
   nativeBuildInputs = [
@@ -80,9 +80,9 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Convert Math-Rich Typst Project to Microsoft Word Format";
     homepage = "https://github.com/sghng/typ2docx";
-    changelog = "https://github.com/sghng/typ2docx/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/sghng/typ2docx/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hhr2020 ];
     mainProgram = "typ2docx";
   };
-}
+})
