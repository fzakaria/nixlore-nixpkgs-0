From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.alibabacloud-openapi-util: migrate to finalAttrs
Date: Fri, 16 Jan 2026 16:26:04 +0000
Message-ID: <480742.patch.c26a012fd9e2@nixpkgs.nixlore.dev>
In-Reply-To: <480742@nixpkgs.nixlore.dev>
References: <480742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480742/commits/c26a012fd9e25c5dd83406935de9a55d26ba9346
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-openapi-util/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix b/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix
index 1658ac3f7335..e612ba35e5f5 100644
--- a/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix
@@ -7,14 +7,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-openapi-util";
   version = "0.2.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_openapi_util";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-hwIrnct1k6YB96QMppgiesPMt3a1jLewa43H9RCZXDQ=";
   };
 
@@ -36,4 +36,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
