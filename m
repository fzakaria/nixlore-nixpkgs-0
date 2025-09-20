From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cmsis-svd: 0.4-unstable-2024-01-25 -> 0.6
Date: Sat, 20 Sep 2025 21:09:20 +0000
Message-ID: <444775.patch.f46ba86dbd50@nixpkgs.nixlore.dev>
In-Reply-To: <444775@nixpkgs.nixlore.dev>
References: <444775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444775/commits/f46ba86dbd504cda37e55f5820ca935bc48976d9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cmsis-svd/cmsis-svd/compare/38d21d30abd0d4c2f34fd79d83b34392ed4bb7a3..python-0.6

Changelog: https://github.com/cmsis-svd/cmsis-svd/blob/python-0.6/CHANGELOG
---
 pkgs/development/python-modules/cmsis-svd/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cmsis-svd/default.nix b/pkgs/development/python-modules/cmsis-svd/default.nix
index b3197b6f89ef..c7e9f0a07c0e 100644
--- a/pkgs/development/python-modules/cmsis-svd/default.nix
+++ b/pkgs/development/python-modules/cmsis-svd/default.nix
@@ -7,16 +7,16 @@
   lxml,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "cmsis-svd";
-  version = "0.4-unstable-2024-01-25";
+  version = "0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cmsis-svd";
     repo = "cmsis-svd";
-    rev = "38d21d30abd0d4c2f34fd79d83b34392ed4bb7a3";
-    hash = "sha256-lFA0sNHVj4a4+EwOTmFUbM/nhmzJ4mx4GvT6Ykutakk=";
+    tag = "python-${version}";
+    hash = "sha256-fx9eR9/Nw/oxPaP9rm1G6sjGI7iU4bhkmTS7f8i2RrQ=";
   };
 
   preBuild = ''
@@ -38,6 +38,7 @@ buildPythonPackage {
   meta = {
     description = "CMSIS SVD parser";
     homepage = "https://github.com/cmsis-svd/cmsis-svd";
+    changelog = "https://github.com/cmsis-svd/cmsis-svd/blob/${src.rev}/CHANGELOG";
     maintainers = [ lib.maintainers.dump_stack ];
     license = lib.licenses.asl20;
   };
