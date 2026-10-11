From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shapely: 2.1.2 -> 2.2.0
Date: Sun, 11 Oct 2026 20:05:49 +0000
Message-ID: <572939.patch.e51bacdd4c06@nixpkgs.nixlore.dev>
In-Reply-To: <572939@nixpkgs.nixlore.dev>
References: <572939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572939/commits/e51bacdd4c06251c822f21ac2223376875bacf34
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shapely/default.nix        | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index bd44c37972cb..79d52056f024 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -4,36 +4,45 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  pyprojectVersionPatchHook,
 
+  # build deps
   cython,
+  meson-python,
+  pkg-config,
+
+  # runtime deps
   geos,
   numpy,
   oldest-supported-numpy,
-  setuptools,
-  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "shapely";
-  version = "2.1.2";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "shapely";
     repo = "shapely";
     tag = version;
-    hash = "sha256-tnnOJsAI3v52ngFOIUIkeDuRIu2JlZGuHreVv4W8LeE=";
+    hash = "sha256-ddBbNAahYK1/+VtCYVqjrhOfRAtZERv7axTHrYlYBfA=";
   };
 
   nativeBuildInputs = [
+    pyprojectVersionPatchHook
+    pkg-config
+  ];
+
+  build-system = [
+    meson-python
     cython
-    geos # for geos-config
-    oldest-supported-numpy
-    setuptools
-    wheel
   ];
 
-  buildInputs = [ geos ];
+  buildInputs = [
+    oldest-supported-numpy
+    geos
+  ];
 
   dependencies = [ numpy ];
 
