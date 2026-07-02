From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overturemaps: 0.20.0 -> 1.0.1
Date: Thu, 02 Jul 2026 21:50:02 +0000
Message-ID: <537954.patch.24a3c59b4121@nixpkgs.nixlore.dev>
In-Reply-To: <537954@nixpkgs.nixlore.dev>
References: <537954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537954/commits/24a3c59b412141826b3df39b9b19e92af0b8ab2f
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overturemaps/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
index d5ab35d1c6a0..039ed509d483 100644
--- a/pkgs/by-name/ov/overturemaps/package.nix
+++ b/pkgs/by-name/ov/overturemaps/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "overturemaps";
-  version = "0.20.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rvc1MpqCdRGuMWS5CSDev9SFgyVX8VczopXU/lWAyxg=";
+    hash = "sha256-yKl13Y9kRCGHzoqeZIQEac/PrByTCtCQFaz8sUgeVIs=";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -20,13 +20,19 @@ python3Packages.buildPythonPackage rec {
 
   dependencies = with python3Packages; [
     click
+    colorama
     geopandas
     numpy
     orjson
     pyarrow
+    pyfiglet
     shapely
+    tqdm
   ];
 
+  # Drop once tqdm 4.67.3 reaches master
+  pythonRelaxDeps = [ "tqdm" ];
+
   pythonImportsCheck = [ "overturemaps" ];
 
   meta = {
