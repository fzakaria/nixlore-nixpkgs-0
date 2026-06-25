From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] python3Packages.alibabacloud-tea-util: migrate to finalAttrs
Date: Thu, 25 Jun 2026 23:27:49 +0000
Message-ID: <535426.patch.eae69d272eee@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/eae69d272eee252eae27dcc4619ba7b0c1d3adac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-tea-util/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-tea-util/default.nix b/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
index f8356abd01c3..60f619147053 100644
--- a/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
@@ -6,14 +6,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-tea-util";
   version = "0.3.14";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_tea_util";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-cI58n2RkGjyeDlZjZdLyNnX418Kj4pcdlALO7eBAjNs=";
   };
 
@@ -32,4 +32,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
