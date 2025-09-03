From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mapclassify: disable tests depending on an internet connection
Date: Wed, 03 Sep 2025 16:21:38 +0000
Message-ID: <439902.patch.4858a62b11cb@nixpkgs.nixlore.dev>
In-Reply-To: <439902@nixpkgs.nixlore.dev>
References: <439902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439902/commits/4858a62b11cbd3798f6d38dea87366ae242460cf
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mapclassify/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mapclassify/default.nix b/pkgs/development/python-modules/mapclassify/default.nix
index ef30592b9b66..2ce7804f896b 100644
--- a/pkgs/development/python-modules/mapclassify/default.nix
+++ b/pkgs/development/python-modules/mapclassify/default.nix
@@ -48,10 +48,16 @@ buildPythonPackage rec {
 
   # requires network access
   disabledTestPaths = [
+    # this module does http requests *at import time*
     "mapclassify/tests/test_greedy.py"
+    # depends on remote data
     "mapclassify/tests/test_rgba.py"
-    # Abort trap: 6
-    "mapclassify/tests/test_mapclassify.py"
+  ];
+
+  disabledTests = [
+    # depends on remote datasets
+    "test_legendgram_map"
+    "test_legendgram_most_recent_cmap"
   ];
 
   pythonImportsCheck = [ "mapclassify" ];
