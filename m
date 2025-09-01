From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kanidm: 1.0.0-2024-04-22 -> 1.2.0
Date: Mon, 01 Sep 2025 21:55:08 +0000
Message-ID: <439349.patch.bd531a258518@nixpkgs.nixlore.dev>
In-Reply-To: <439349@nixpkgs.nixlore.dev>
References: <439349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439349/commits/bd531a25851820457c4eddc5747017b91c3d748e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kanidm/default.nix         | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/kanidm/default.nix b/pkgs/development/python-modules/kanidm/default.nix
index 042ac0c0188a..fe62e6cff1a1 100644
--- a/pkgs/development/python-modules/kanidm/default.nix
+++ b/pkgs/development/python-modules/kanidm/default.nix
@@ -2,10 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
 
   # build
-  poetry-core,
+  pdm-backend,
 
   # propagates
   aiohttp,
@@ -19,28 +18,23 @@
   pytestCheckHook,
 }:
 
-let
-  pname = "kanidm";
-  version = "1.0.0-2024-04-22";
-in
 buildPythonPackage rec {
-  inherit pname version;
+  pname = "kanidm";
+  version = "1.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "kanidm";
     repo = "kanidm";
-    rev = "a0f743d8c8e7a6b6b0775e64774fc5175464cab6";
-    hash = "sha256-W2v3/osDrjRQqz2DqoG90SGcu4K6G2ypMTfE6Xq5qNI=";
+    rev = "1774f9428ccdc357d514652acbcae49f6b16687a";
+    hash = "sha256-SE3b9Ug0EZFygGf9lsmVsQzmop9qOMiCUsbO//1QWF8=";
   };
 
   sourceRoot = "${src.name}/pykanidm";
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ pdm-backend ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     authlib
     pydantic
