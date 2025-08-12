From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.censys: refactor
Date: Tue, 12 Aug 2025 23:16:28 +0000
Message-ID: <433233.patch.280ea773edd4@nixpkgs.nixlore.dev>
In-Reply-To: <433233@nixpkgs.nixlore.dev>
References: <433233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433233/commits/280ea773edd42209f2a6884acca77667f63a8815
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/censys/default.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/censys/default.nix b/pkgs/development/python-modules/censys/default.nix
index 7947100b755f..86b35539f5f9 100644
--- a/pkgs/development/python-modules/censys/default.nix
+++ b/pkgs/development/python-modules/censys/default.nix
@@ -15,6 +15,7 @@
   requests-mock,
   responses,
   rich,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -22,7 +23,7 @@ buildPythonPackage rec {
   version = "2.2.18";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "censys";
@@ -48,17 +49,11 @@ buildPythonPackage rec {
     pytestCheckHook
     requests-mock
     responses
-  ];
-
-  pythonRelaxDeps = [
-    "backoff"
-    "requests"
-    "rich"
+    writableTmpDirAsHomeHook
   ];
 
   # The tests want to write a configuration file
   preCheck = ''
-    export HOME=$(mktemp -d)
     mkdir -p $HOME
   '';
 
@@ -67,8 +62,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python API wrapper for the Censys Search Engine (censys.io)";
     homepage = "https://github.com/censys/censys-python";
-    changelog = "https://github.com/censys/censys-python/releases/tag/v${version}";
-    license = with licenses; [ asl20 ];
+    changelog = "https://github.com/censys/censys-python/releases/tag/v${src.tag}";
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "censys";
   };
