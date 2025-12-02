From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyproj: skip tests broken by PROJ 9.7.1
Date: Tue, 02 Dec 2025 21:07:33 +0000
Message-ID: <467270.patch.e33a605d6d2b@nixpkgs.nixlore.dev>
In-Reply-To: <467270@nixpkgs.nixlore.dev>
References: <467270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467270/commits/e33a605d6d2bdff9e7be402a4ab1bf11bdfe61e0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyproj/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index a991be205b01..24a33e3733af 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -75,6 +75,9 @@ buildPythonPackage rec {
     "test_sync__source_id__list"
     "test_sync_download"
     "test_transformer_group__download_grids"
+    # https://github.com/pyproj4/pyproj/issues/1553
+    "test_datum_horizontal"
+    "test_sub_crs"
   ];
 
   pythonImportsCheck = [
