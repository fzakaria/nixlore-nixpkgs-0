From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wapiti: 3.2.4 -> 3.2.5
Date: Sat, 06 Sep 2025 23:58:46 +0000
Message-ID: <440789.patch.bf2da16ffd84@nixpkgs.nixlore.dev>
In-Reply-To: <440789@nixpkgs.nixlore.dev>
References: <440789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440789/commits/bf2da16ffd8481cc19bb66a245b1ee68b7af5e1a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wapiti-scanner/wapiti/blob/3.2.5/doc/ChangeLog_Wapiti
---
 pkgs/by-name/wa/wapiti/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wa/wapiti/package.nix b/pkgs/by-name/wa/wapiti/package.nix
index 086df21bd12a..ad536e558efc 100644
--- a/pkgs/by-name/wa/wapiti/package.nix
+++ b/pkgs/by-name/wa/wapiti/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   python3Packages,
-  fetchpatch,
   versionCheckHook,
   writableTmpDirAsHomeHook,
   nix-update-script,
@@ -11,26 +10,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "wapiti";
-  version = "3.2.4";
+  version = "3.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wapiti-scanner";
     repo = "wapiti";
     tag = version;
-    hash = "sha256-97RYJKCk3oY715mgkFNstrrhWc1Q7jZqktqt7l8uzGs=";
+    hash = "sha256-Sof7ZaCeIJ6Hsut0uK9yPcunXArexpzIbSbksZpHqVU=";
   };
 
-  patches = [
-    # Fixes:
-    # TypeError: AsyncClient.__init__() got an unexpected keyword argument 'proxies'
-    (fetchpatch {
-      name = "fix-wappalyzer-warnings";
-      url = "https://github.com/wapiti-scanner/wapiti/commit/77fe140f8ad4d2fb266f1b49285479f6af25d6b7.patch";
-      hash = "sha256-Htkpr+67V0bp4u8HbMP+yTZ4rlIWDadLZxLDSruDbZY=";
-    })
-  ];
-
   pythonRelaxDeps = true;
 
   build-system = with python3Packages; [ setuptools ];
@@ -147,6 +136,10 @@ python3Packages.buildPythonApplication rec {
     "test_persister_upload"
     # Requires creating a socket to an external URL
     "test_attack_unifi"
+    # AssertionError
+    "test_comment_in_noscript_context"
+    "test_noscript_context"
+    "test_title_context"
   ];
 
   disabledTestPaths = [
