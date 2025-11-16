From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wapiti: 3.2.6 -> 3.2.10
Date: Sun, 16 Nov 2025 21:00:57 +0000
Message-ID: <462372.patch.e4ab8d175cdd@nixpkgs.nixlore.dev>
In-Reply-To: <462372@nixpkgs.nixlore.dev>
References: <462372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462372/commits/e4ab8d175cddfe4fdfd869ccd17884c51292c1a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wapiti-scanner/wapiti/blob/3.2.10/doc/ChangeLog_Wapiti
---
 pkgs/by-name/wa/wapiti/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wapiti/package.nix b/pkgs/by-name/wa/wapiti/package.nix
index 54915ee3556b..d3d750f0a16b 100644
--- a/pkgs/by-name/wa/wapiti/package.nix
+++ b/pkgs/by-name/wa/wapiti/package.nix
@@ -2,22 +2,23 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
+  php,
   python3Packages,
   versionCheckHook,
   writableTmpDirAsHomeHook,
-  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "wapiti";
-  version = "3.2.6";
+  version = "3.2.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wapiti-scanner";
     repo = "wapiti";
     tag = version;
-    hash = "sha256-dcPFHy7W6wJ+KpD8e9VfO+AgedwaA2+xeJImxRxq4oE=";
+    hash = "sha256-/w5t/BcMPewl0Wp6vx9kZamqHArb7+fnfktfEIUDL8Y=";
   };
 
   pythonRelaxDeps = true;
@@ -42,6 +43,7 @@ python3Packages.buildPythonApplication rec {
     mitmproxy
     msgpack
     packaging
+    playwright
     pyasn1
     sqlalchemy
     tld
@@ -63,6 +65,7 @@ python3Packages.buildPythonApplication rec {
       pytestCheckHook
     ]
     ++ [
+      php
       versionCheckHook
       writableTmpDirAsHomeHook
     ];
@@ -170,7 +173,7 @@ python3Packages.buildPythonApplication rec {
       if a script is vulnerable.
     '';
     homepage = "https://wapiti-scanner.github.io/";
-    changelog = "https://github.com/wapiti-scanner/wapiti/blob/${version}/doc/ChangeLog_Wapiti";
+    changelog = "https://github.com/wapiti-scanner/wapiti/blob/${src.tag}/doc/ChangeLog_Wapiti";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "wapiti";
