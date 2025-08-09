From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-fx: remove future
Date: Sat, 09 Aug 2025 10:10:52 +0000
Message-ID: <432227.patch.4bf9b4604148@nixpkgs.nixlore.dev>
In-Reply-To: <432227@nixpkgs.nixlore.dev>
References: <432227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432227/commits/4bf9b46041486f4dafc01155c6d6e9fee0aa9948
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-fx/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-fx/default.nix b/pkgs/development/python-modules/python-fx/default.nix
index 571405cce6ff..2f63ca723426 100644
--- a/pkgs/development/python-modules/python-fx/default.nix
+++ b/pkgs/development/python-modules/python-fx/default.nix
@@ -8,7 +8,6 @@
   dacite,
   decorator,
   fetchFromGitHub,
-  future,
   first,
   jsonpath-ng,
   loguru,
@@ -54,14 +53,13 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ antlr4 ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     antlr4-python3-runtime
     asciimatics
     click
     dacite
     decorator
     first
-    future
     jsonpath-ng
     loguru
     overrides
@@ -88,8 +86,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Module to view JSON in a TUI";
     homepage = "https://github.com/cielong/pyfx";
-    changelog = "https://github.com/cielong/pyfx/releases/tag/v${version}";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/cielong/pyfx/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "pyfx";
   };
