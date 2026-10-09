From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/64] python3Packages.wunsen: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:30 +0000
Message-ID: <572090.patch.d43c08d1ac7e@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/d43c08d1ac7e948aea38350221d75aff6907e8fb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wunsen/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/wunsen/default.nix b/pkgs/development/python-modules/wunsen/default.nix
index eae2eb9ea348..9f28385549d9 100644
--- a/pkgs/development/python-modules/wunsen/default.nix
+++ b/pkgs/development/python-modules/wunsen/default.nix
@@ -10,7 +10,7 @@
   khanaa,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wunsen";
   version = "0.0.3";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cakimpei";
     repo = "wunsen";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lMEhtcWG+S3vAz+Y/qDxhaZslsO0pbs5xUn5QgZNs2U=";
   };
 
@@ -28,9 +28,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [
-    "-s"
-    "tests"
+  unittestFlags = [
+    "--start-directory=tests"
   ];
 
   pythonImportsCheck = [ "wunsen" ];
@@ -38,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "Transliterate/transcribe other languages into Thai Topics";
     homepage = "https://github.com/cakimpei/wunsen";
-    changelog = "https://github.com/cakimpei/wunsen/releases/tag/v${version}";
+    changelog = "https://github.com/cakimpei/wunsen/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ vizid ];
   };
-}
+})
