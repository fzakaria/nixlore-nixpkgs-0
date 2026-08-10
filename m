From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.newversion: modernize
Date: Mon, 10 Aug 2026 08:15:05 +0000
Message-ID: <551043.patch.68e532a19161@nixpkgs.nixlore.dev>
In-Reply-To: <551043@nixpkgs.nixlore.dev>
References: <551043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551043/commits/68e532a19161b6e394da263b25fd41f2520882aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/newversion/default.nix         | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/newversion/default.nix b/pkgs/development/python-modules/newversion/default.nix
index 328161064375..cbd9405c846d 100644
--- a/pkgs/development/python-modules/newversion/default.nix
+++ b/pkgs/development/python-modules/newversion/default.nix
@@ -3,12 +3,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   packaging,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   setuptools,
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "newversion";
   version = "3.1.0";
   pyproject = true;
@@ -16,13 +17,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "vemel";
     repo = "newversion";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-R26yZQnQN/+e8XD3YKl+3bJKGnZaVzOVoTlGHOyratg=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  dependencies = [
     packaging
     typing-extensions
   ];
@@ -34,9 +37,9 @@ buildPythonPackage rec {
   meta = {
     description = "PEP 440 version manager";
     homepage = "https://github.com/vemel/newversion";
-    changelog = "https://github.com/vemel/newversion/releases/tag/${version}";
+    changelog = "https://github.com/vemel/newversion/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "newversion";
   };
-}
+})
