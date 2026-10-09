From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/64] python3Packages.clustershell: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:55:49 +0000
Message-ID: <572090.patch.9b37f1c75a98@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/9b37f1c75a98ebb8489766f5c67cda1eea33d777
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clustershell/default.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/clustershell/default.nix b/pkgs/development/python-modules/clustershell/default.nix
index 6c18d2b35da6..861f7827c1f2 100644
--- a/pkgs/development/python-modules/clustershell/default.nix
+++ b/pkgs/development/python-modules/clustershell/default.nix
@@ -14,13 +14,14 @@
   bash,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "clustershell";
   version = "1.10.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "clustershell";
+    inherit (finalAttrs) version;
     hash = "sha256-snrwuqnRsQrGonKXALA+WieWyDjLtqrxkCaYImq56oo=";
   };
 
@@ -61,10 +62,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ClusterShell" ];
 
-  unittestFlagsArray = [
-    "tests"
-    "-p"
-    "'*Test.py'"
+  unittestFlags = [
+    "--start-directory=tests"
+    "--pattern=*Test.py"
   ];
 
   # Many tests want to open network connections
@@ -93,4 +93,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl21;
     maintainers = [ lib.maintainers.alexvorobiev ];
   };
-}
+})
