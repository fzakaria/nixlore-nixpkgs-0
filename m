From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.basemap-data: modernize
Date: Sat, 06 Jun 2026 08:08:49 +0000
Message-ID: <528700.patch.e5db326ce344@nixpkgs.nixlore.dev>
In-Reply-To: <528700@nixpkgs.nixlore.dev>
References: <528700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528700/commits/e5db326ce3440e0a9a6e5b3671912f3ac81386d1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/basemap-data/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/basemap-data/default.nix b/pkgs/development/python-modules/basemap-data/default.nix
index 2a736ab2c2d9..8effe0119436 100644
--- a/pkgs/development/python-modules/basemap-data/default.nix
+++ b/pkgs/development/python-modules/basemap-data/default.nix
@@ -5,14 +5,14 @@
   basemap,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "basemap-data";
   pyproject = true;
   inherit (basemap) version src;
 
   build-system = [ setuptools ];
 
-  sourceRoot = "${src.name}/data/basemap_data";
+  sourceRoot = "${finalAttrs.src.name}/data/basemap_data";
 
   # no tests
   doCheck = false;
@@ -28,4 +28,4 @@ buildPythonPackage rec {
     ];
     teams = [ lib.teams.geospatial ];
   };
-}
+})
