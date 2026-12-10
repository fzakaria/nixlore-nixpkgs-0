From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.meteorjson: also distribute orjson namespace
Date: Thu, 10 Dec 2026 19:07:33 +0000
Message-ID: <600461.patch.090099d5b2ce@nixpkgs.nixlore.dev>
In-Reply-To: <600461@nixpkgs.nixlore.dev>
References: <600461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600461/commits/090099d5b2ce8478af2bf0450cc30b09a765ff2b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meteorjson/default.nix | 9 ++++++++-
 pkgs/development/python-modules/orjson/default.nix     | 8 ++++----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/meteorjson/default.nix b/pkgs/development/python-modules/meteorjson/default.nix
index 6f78461e3dcb..f93c43a73b95 100644
--- a/pkgs/development/python-modules/meteorjson/default.nix
+++ b/pkgs/development/python-modules/meteorjson/default.nix
@@ -46,7 +46,14 @@ buildPythonPackage (finalAttrs: {
     orjson = [ meteorjson-orjson ];
   };
 
-  pythonImportsCheck = [ "meteorjson" ];
+  postInstall = ''
+    ln -s meteorjson "$out/${python.sitePackages}/orjson"
+  '';
+
+  pythonImportsCheck = [
+    "meteorjson"
+    "orjson"
+  ];
 
   nativeCheckInputs = [
     numpy
diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 67cc84e850da..6fc2cce09342 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  meteorjson-orjson,
+  meteorjson,
   mkPythonMetaPackage,
 
   # for passthru.tests
@@ -13,9 +13,9 @@
 
 mkPythonMetaPackage {
   pname = "orjson";
-  inherit (meteorjson-orjson) version;
+  inherit (meteorjson) version;
 
-  dependencies = [ meteorjson-orjson ];
+  dependencies = [ meteorjson ];
 
   passthru.tests = {
     inherit
@@ -28,7 +28,7 @@ mkPythonMetaPackage {
   };
 
   meta = {
-    inherit (meteorjson-orjson.meta)
+    inherit (meteorjson.meta)
       changelog
       description
       homepage
