From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.xarray: use finalAttrs pattern
Date: Tue, 14 Apr 2026 09:05:00 +0000
Message-ID: <509866.patch.91cbfa90ac18@nixpkgs.nixlore.dev>
In-Reply-To: <509866@nixpkgs.nixlore.dev>
References: <509866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509866/commits/91cbfa90ac180a9fbc3ad9548a7be006e77af2df
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xarray/default.nix            | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 84b5816a76cc..94bf18a5de9f 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -35,7 +35,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xarray";
   version = "2026.04.0";
   pyproject = true;
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pydata";
     repo = "xarray";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-BsgL+Xo9fTMLLdz5AfScnKGuBa76cE85LuUzB4ZNLiY=";
   };
 
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     pandas
   ];
 
-  optional-dependencies = lib.fix (self: {
+  optional-dependencies = {
     accel = [
       bottleneck
       # flox
@@ -90,8 +90,10 @@ buildPythonPackage rec {
       # nc-time-axis
       seaborn
     ];
-    complete = with self; accel ++ io ++ etc ++ parallel ++ viz;
-  });
+    complete =
+      with finalAttrs.finalPackage.passthru.optional-dependencies;
+      accel ++ io ++ etc ++ parallel ++ viz;
+  };
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -102,7 +104,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "xarray" ];
 
   meta = {
-    changelog = "https://github.com/pydata/xarray/blob/${src.tag}/doc/whats-new.rst";
+    changelog = "https://github.com/pydata/xarray/blob/${finalAttrs.src.tag}/doc/whats-new.rst";
     description = "N-D labeled arrays and datasets in Python";
     homepage = "https://github.com/pydata/xarray";
     license = lib.licenses.asl20;
@@ -110,4 +112,4 @@ buildPythonPackage rec {
       doronbehar
     ];
   };
-}
+})
