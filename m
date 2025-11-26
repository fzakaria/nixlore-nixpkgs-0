From: "Michal Trybus" <komar007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] marksman: minor refactor
Date: Wed, 26 Nov 2025 05:30:27 +0000
Message-ID: <465158.patch.d0028abcb760@nixpkgs.nixlore.dev>
In-Reply-To: <465158@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158/commits/d0028abcb760cc6f165c4cb51473cf85907cbb98
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marksman/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
index 18886083b262..a067a757f511 100644
--- a/pkgs/by-name/ma/marksman/package.nix
+++ b/pkgs/by-name/ma/marksman/package.nix
@@ -18,8 +18,8 @@ buildDotnetModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "artempyanykh";
     repo = "marksman";
-    rev = finalAttrs.version;
-    sha256 = "sha256-rEGMh4QsxTe35psbflYGgjjDDf0TzvItkx/ARE8ZC1E=";
+    tag = finalAttrs.version;
+    hash = "sha256-rEGMh4QsxTe35psbflYGgjjDDf0TzvItkx/ARE8ZC1E=";
   };
 
   projectFile = "Marksman/Marksman.fsproj";
@@ -45,7 +45,7 @@ buildDotnetModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Language Server for Markdown";
     longDescription = ''
       Marksman is a program that integrates with your editor
@@ -56,8 +56,8 @@ buildDotnetModule (finalAttrs: {
       references that enable Zettelkasten-like note taking.
     '';
     homepage = "https://github.com/artempyanykh/marksman";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       stasjok
       plusgut
     ];
