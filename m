From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/64] python3Packages.mkdocs: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:02 +0000
Message-ID: <572090.patch.1ae8b3a82923@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/1ae8b3a8292336e352dc05ab59323fc37f0a1b84
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs/default.nix           | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
index c82a0e7e3f88..1dfff4cb3606 100644
--- a/pkgs/development/python-modules/mkdocs/default.nix
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -32,7 +32,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mkdocs";
   version = "1.6.1";
   pyproject = true;
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mkdocs";
     repo = "mkdocs";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-JQSOgV12iYE6FubxdoJpWy9EHKFxyKoxrm/7arCn9Ak=";
   };
 
@@ -80,19 +80,18 @@ buildPythonPackage rec {
     unittestCheckHook
     mock
   ]
-  ++ optional-dependencies.i18n;
+  ++ finalAttrs.finalPackage.passthru.optional-dependencies.i18n;
 
-  unittestFlagsArray = [
+  unittestFlags = [
+    "--start-directory=mkdocs"
+    "--pattern=*tests.py"
     "-v"
-    "-p"
-    "'*tests.py'"
-    "mkdocs"
   ];
 
   pythonImportsCheck = [ "mkdocs" ];
 
   meta = {
-    changelog = "https://github.com/mkdocs/mkdocs/releases/tag/${version}";
+    changelog = "https://github.com/mkdocs/mkdocs/releases/tag/${finalAttrs.src.tag}";
     description = "Project documentation with Markdown / static website generator";
     mainProgram = "mkdocs";
     downloadPage = "https://github.com/mkdocs/mkdocs";
@@ -108,4 +107,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ rkoe ];
   };
-}
+})
