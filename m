From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.gdown: modernize
Date: Sun, 11 Jan 2026 12:45:04 +0000
Message-ID: <479012.patch.02138a25ff2b@nixpkgs.nixlore.dev>
In-Reply-To: <479012@nixpkgs.nixlore.dev>
References: <479012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479012/commits/02138a25ff2ba30c2522bce7603fb372b863df12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gdown/default.nix          | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index ef885602c899..4ff22bd1fa2b 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -3,26 +3,22 @@
   beautifulsoup4,
   buildPythonPackage,
   fetchPypi,
-  hatchling,
-  hatch-vcs,
-  hatch-fancy-pypi-readme,
   filelock,
+  hatch-fancy-pypi-readme,
+  hatch-vcs,
+  hatchling,
   requests,
-  tqdm,
   setuptools,
-  six,
-  pythonOlder,
+  tqdm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gdown";
   version = "5.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-JHwq0fV521tmtUwE5qhxmV/I/XAhcIuVC4unsyz5AyM=";
   };
 
@@ -32,13 +28,12 @@ buildPythonPackage rec {
     hatch-fancy-pypi-readme
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     beautifulsoup4
     filelock
     requests
-    tqdm
     setuptools
-    six
+    tqdm
   ]
   ++ requests.optional-dependencies.socks;
 
@@ -50,10 +45,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "CLI tool for downloading large files from Google Drive";
-    mainProgram = "gdown";
     homepage = "https://github.com/wkentaro/gdown";
-    changelog = "https://github.com/wkentaro/gdown/releases/tag/v${version}";
+    changelog = "https://github.com/wkentaro/gdown/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ breakds ];
+    mainProgram = "gdown";
   };
-}
+})
