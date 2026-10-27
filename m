From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.async-lru: use finalAttrs
Date: Tue, 27 Oct 2026 05:48:27 +0000
Message-ID: <579544.patch.b4cb854f191b@nixpkgs.nixlore.dev>
In-Reply-To: <579544@nixpkgs.nixlore.dev>
References: <579544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579544/commits/b4cb854f191b3b823a4720b3fcadfac5f5d562a5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/async-lru/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/async-lru/default.nix b/pkgs/development/python-modules/async-lru/default.nix
index 918cbcf8be48..8bb36067dc46 100644
--- a/pkgs/development/python-modules/async-lru/default.nix
+++ b/pkgs/development/python-modules/async-lru/default.nix
@@ -9,7 +9,7 @@
   pytest-timeout,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "async-lru";
   version = "2.4.0";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "async-lru";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-QhzAHU9y1Wdckd6ZrdVvSU0BcO3TaTr6X5QrPNQ/pvM=";
   };
 
@@ -33,10 +33,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "async_lru" ];
 
   meta = {
-    changelog = "https://github.com/aio-libs/async-lru/releases/tag/${src.tag}";
+    changelog = "https://github.com/aio-libs/async-lru/releases/tag/${finalAttrs.src.tag}";
     description = "Simple lru cache for asyncio";
     homepage = "https://github.com/wikibusiness/async_lru";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
