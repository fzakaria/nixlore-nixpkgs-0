From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.blockbuster: modernize
Date: Mon, 12 Oct 2026 20:37:50 +0000
Message-ID: <573356.patch.0dce552c5dd8@nixpkgs.nixlore.dev>
In-Reply-To: <573356@nixpkgs.nixlore.dev>
References: <573356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573356/commits/0dce552c5dd819009800ede284ab3c1f493c4570
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/python-modules/blockbuster/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/blockbuster/default.nix b/pkgs/development/python-modules/blockbuster/default.nix
index 5719688632aa..15373b115b5f 100644
--- a/pkgs/development/python-modules/blockbuster/default.nix
+++ b/pkgs/development/python-modules/blockbuster/default.nix
@@ -9,7 +9,7 @@
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "blockbuster";
   version = "1.5.29";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cbornet";
     repo = "blockbuster";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RIy5xjTpw6Bsxo1oiKQ5fbrBpkL8eujOY85G2GW2lrI=";
   };
 
@@ -39,13 +39,15 @@ buildPythonPackage rec {
   ];
 
   __darwinAllowLocalNetworking = true;
+  __structuredAttrs = true;
 
   pythonImportsCheck = [ "blockbuster" ];
 
   meta = {
     description = "Utility to detect blocking calls in the async event loop";
     homepage = "https://github.com/cbornet/blockbuster";
+    changelog = "https://github.com/cbornet/blockbuster/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
