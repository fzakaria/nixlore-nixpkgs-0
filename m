From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Package.imagecorruptions: use `fetchFromGitHub`
Date: Wed, 18 Nov 2026 12:18:37 +0000
Message-ID: <589905.patch.f8a48fc4bc3f@nixpkgs.nixlore.dev>
In-Reply-To: <589905@nixpkgs.nixlore.dev>
References: <589905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589905/commits/f8a48fc4bc3fdf132caaccae114f941165c22c56
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imagecorruptions/default.nix    | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/imagecorruptions/default.nix b/pkgs/development/python-modules/imagecorruptions/default.nix
index 2d07f25d3ec7..362e2fbb69e5 100644
--- a/pkgs/development/python-modules/imagecorruptions/default.nix
+++ b/pkgs/development/python-modules/imagecorruptions/default.nix
@@ -1,6 +1,6 @@
 {
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   numpy,
   scikit-image,
@@ -8,14 +8,16 @@
   opencv-python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttr: {
   pname = "imagecorruptions";
   version = "1.1.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-BE4XPyTVk0iZvb81lr++yRfoCD5Qfu1YOrIXq+u+CE0=";
+  src = fetchFromGitHub {
+    owner = "bethgelab";
+    repo = "imagecorruptions";
+    tag = "v${finalAttr.version}";
+    hash = "sha256-xAFBFe6D0lspenDwa7Sly+/QWBQiAfuNUf3ZuaYqD54=";
   };
 
   build-system = [ setuptools ];
@@ -35,4 +37,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rakesh4g ];
   };
-}
+})
