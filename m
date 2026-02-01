From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.polyfactory: cleanup
Date: Sun, 01 Feb 2026 10:33:30 +0000
Message-ID: <485890.patch.547105034b46@nixpkgs.nixlore.dev>
In-Reply-To: <485890@nixpkgs.nixlore.dev>
References: <485890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485890/commits/547105034b46cbbca06f06097453e881aa36ebd6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/polyfactory/default.nix    | 37 +++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index 91b6ba6eb535..1c17443aae4d 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -1,22 +1,28 @@
 {
-  buildPythonPackage,
   lib,
+  buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
-  hypothesis,
+
+  # dependencies
+  aiosqlite,
+  email-validator,
   faker,
+  hypothesis,
   msgspec,
+  pydantic,
+  pymongo,
   sqlalchemy,
-  aiosqlite,
   typing-extensions,
-  pymongo,
+
+  # tests
   pytest-asyncio,
-  pydantic,
   pytestCheckHook,
-  email-validator,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "polyfactory";
   version = "3.2.0";
   pyproject = true;
@@ -24,22 +30,22 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "litestar-org";
     repo = "polyfactory";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-J/CHf85jomybMp2U9l5kbD5q0MtYlY9hZkjxjS2jXvg=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
+    aiosqlite
+    email-validator
     faker
-    typing-extensions
     hypothesis
-    pydantic
-    sqlalchemy
     msgspec
+    pydantic
     pymongo
-    aiosqlite
-    email-validator
+    sqlalchemy
+    typing-extensions
   ];
 
   nativeCheckInputs = [
@@ -48,6 +54,7 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
+    # Requires unpackaged 'beanie'
     "tests/test_beanie_factory.py"
   ];
 
@@ -64,8 +71,8 @@ buildPythonPackage rec {
     homepage = "https://polyfactory.litestar.dev/";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    changelog = "https://github.com/litestar-org/polyfactory/releases/tag/${src.tag}";
+    changelog = "https://github.com/litestar-org/polyfactory/releases/tag/${finalAttrs.src.tag}";
     description = "Simple and powerful factories for mock data generation";
     license = lib.licenses.mit;
   };
-}
+})
