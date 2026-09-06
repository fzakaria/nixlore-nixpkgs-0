From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.thriftpy2: migrate to finalAttrs
Date: Sun, 06 Sep 2026 08:26:49 +0000
Message-ID: <560464.patch.dd126f02bf4c@nixpkgs.nixlore.dev>
In-Reply-To: <560464@nixpkgs.nixlore.dev>
References: <560464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560464/commits/dd126f02bf4c3524531f2562d57f1e6582314c3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/thriftpy2/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/thriftpy2/default.nix b/pkgs/development/python-modules/thriftpy2/default.nix
index 0ce930537463..614851572dee 100644
--- a/pkgs/development/python-modules/thriftpy2/default.nix
+++ b/pkgs/development/python-modules/thriftpy2/default.nix
@@ -9,7 +9,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "thriftpy2";
   version = "0.7.1";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Thriftpy";
     repo = "thriftpy2";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-mpCPE1bDE4bpJMwC71QW/4aJs/82/Oj+jYloXOmZyGA=";
   };
 
@@ -33,6 +33,7 @@ buildPythonPackage rec {
   optional-dependencies = {
     aiohttp = [ aiohttp ];
   };
+
   # Not all needed files seems to be present
   doCheck = false;
 
@@ -41,8 +42,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module for Apache Thrift";
     homepage = "https://github.com/Thriftpy/thriftpy2";
-    changelog = "https://github.com/Thriftpy/thriftpy2/releases/tag/${src.tag}";
+    changelog = "https://github.com/Thriftpy/thriftpy2/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
