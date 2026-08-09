From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.wfuzz: use writableTmpDirAsHomeHook
Date: Sun, 09 Aug 2026 13:21:30 +0000
Message-ID: <550786.patch.526ab2a38c0a@nixpkgs.nixlore.dev>
In-Reply-To: <550786@nixpkgs.nixlore.dev>
References: <550786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550786/commits/526ab2a38c0a74a8cebe200e68860cda80581df2
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wfuzz/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index acf895bec636..e19bb679f054 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -13,6 +13,7 @@
   setuptools,
   six,
   legacy-cgi,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -61,12 +62,9 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     netaddr
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # The tests are requiring a local web server
     "tests/test_acceptance.py"
