From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.myjwt: add mainProgram
Date: Wed, 13 Aug 2025 16:50:07 +0000
Message-ID: <433435.patch.efef2b358992@nixpkgs.nixlore.dev>
In-Reply-To: <433435@nixpkgs.nixlore.dev>
References: <433435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433435/commits/efef2b35899241f700affd577e90d741769344de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myjwt/package.nix                |  1 +
 .../development/python-modules/myjwt/default.nix | 16 ++++++----------
 2 files changed, 7 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/my/myjwt/package.nix

diff --git a/pkgs/by-name/my/myjwt/package.nix b/pkgs/by-name/my/myjwt/package.nix
new file mode 100644
index 000000000000..f9eab6df328f
--- /dev/null
+++ b/pkgs/by-name/my/myjwt/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication myjwt
diff --git a/pkgs/development/python-modules/myjwt/default.nix b/pkgs/development/python-modules/myjwt/default.nix
index 1b791667b90e..45f5c4b89b6c 100644
--- a/pkgs/development/python-modules/myjwt/default.nix
+++ b/pkgs/development/python-modules/myjwt/default.nix
@@ -12,7 +12,6 @@
   pyperclip,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   questionary,
   requests,
   requests-mock,
@@ -23,8 +22,6 @@ buildPythonPackage rec {
   version = "2.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "mBouamama";
     repo = "MyJWT";
@@ -38,9 +35,7 @@ buildPythonPackage rec {
     "questionary"
   ];
 
-  build-system = [
-    poetry-core
-  ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     click
@@ -61,12 +56,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "myjwt" ];
 
-  meta = with lib; {
+  meta = {
     description = "CLI tool for testing vulnerabilities of JSON Web Tokens (JWT)";
     homepage = "https://github.com/mBouamama/MyJWT";
-    changelog = "https://github.com/tyki6/MyJWT/releases/tag/${version}";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
+    changelog = "https://github.com/tyki6/MyJWT/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "myjwt";
     # Build failures
     broken = stdenv.hostPlatform.isDarwin;
   };
