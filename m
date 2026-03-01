From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.dvc-webhdfs: modernize
Date: Sun, 01 Mar 2026 10:05:33 +0000
Message-ID: <495478.patch.7178e83bd3d1@nixpkgs.nixlore.dev>
In-Reply-To: <495478@nixpkgs.nixlore.dev>
References: <495478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495478/commits/7178e83bd3d1334602418883396a6c45e54152cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-webhdfs/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-webhdfs/default.nix b/pkgs/development/python-modules/dvc-webhdfs/default.nix
index 01703e0e5356..818b3fa1e8e0 100644
--- a/pkgs/development/python-modules/dvc-webhdfs/default.nix
+++ b/pkgs/development/python-modules/dvc-webhdfs/default.nix
@@ -9,13 +9,13 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvc-webhdfs";
   version = "3.1.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-bolIQ9Fc52agXGFt7anZvDYSSOk7+eozi5lublHqD+o=";
   };
 
@@ -42,7 +42,8 @@ buildPythonPackage rec {
   meta = {
     description = "Webhdfs plugin for dvc";
     homepage = "https://pypi.org/project/dvc-webhdfs/";
+    changelog = "https://github.com/iterative/dvc-webhdfs/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
