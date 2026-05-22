From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsbeautifier: modernize and migrate to pyproject
Date: Fri, 22 May 2026 12:36:54 +0000
Message-ID: <523008.patch.6fa3ef586f52@nixpkgs.nixlore.dev>
In-Reply-To: <523008@nixpkgs.nixlore.dev>
References: <523008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523008/commits/6fa3ef586f526a42b238ec526fd5a554a1797e48
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsbeautifier/default.nix        | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
index 547bc9d1215b..ea43e25bc41a 100644
--- a/pkgs/development/python-modules/jsbeautifier/default.nix
+++ b/pkgs/development/python-modules/jsbeautifier/default.nix
@@ -5,19 +5,21 @@
   editorconfig,
   pytestCheckHook,
   six,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jsbeautifier";
   version = "1.15.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-W7GNnvuTMdglc1+8U2DujxqsXlJ4AEKAOUOqf4VPdZI=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+  dependencies = [
     editorconfig
     six
   ];
@@ -32,8 +34,8 @@ buildPythonPackage rec {
     description = "JavaScript unobfuscator and beautifier";
     mainProgram = "js-beautify";
     homepage = "http://jsbeautifier.org";
-    changelog = "https://github.com/beautify-web/js-beautify/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/beautify-web/js-beautify/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ apeyroux ];
   };
-}
+})
