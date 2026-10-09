From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/64] python3Packages.zdaemon: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:31 +0000
Message-ID: <572090.patch.04998e56f9e4@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/04998e56f9e449ac02136f0777a53821f00510e9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zdaemon/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zdaemon/default.nix b/pkgs/development/python-modules/zdaemon/default.nix
index 0fbf5b4607ff..91c03c76d548 100644
--- a/pkgs/development/python-modules/zdaemon/default.nix
+++ b/pkgs/development/python-modules/zdaemon/default.nix
@@ -9,13 +9,14 @@
   zope-testing,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zdaemon";
   version = "5.2.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "zdaemon";
+    inherit (finalAttrs) version;
     hash = "sha256-8GwsfK9RnHYINPj+JuVzWVDVAX9y1cII3IsZABQFlM0=";
   };
 
@@ -35,15 +36,15 @@ buildPythonPackage rec {
     zope-testing
   ];
 
-  unittestFlagsArray = [ "src/zdaemon/tests" ];
+  unittestFlags = [ "--start-directory=src/zdaemon/tests" ];
 
   meta = {
     description = "Daemon process control library and tools for Unix-based systems";
     mainProgram = "zdaemon";
     homepage = "https://github.com/zopefoundation/zdaemon";
-    changelog = "https://github.com/zopefoundation/zdaemon/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/zopefoundation/zdaemon/blob/${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.zpl21;
     maintainers = [ ];
     broken = true;
   };
-}
+})
