From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytorch-memlab: migrate to finalAttrs
Date: Wed, 10 Jun 2026 04:03:38 +0000
Message-ID: <530211.patch.2239b501d0cc@nixpkgs.nixlore.dev>
In-Reply-To: <530211@nixpkgs.nixlore.dev>
References: <530211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530211/commits/2239b501d0cc3e7eee915573e733f12647c81330
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytorch-memlab/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-memlab/default.nix b/pkgs/development/python-modules/pytorch-memlab/default.nix
index 49d3a25cfe2e..7a1ae6a13114 100644
--- a/pkgs/development/python-modules/pytorch-memlab/default.nix
+++ b/pkgs/development/python-modules/pytorch-memlab/default.nix
@@ -9,7 +9,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytorch-memlab";
   version = "0.3.2";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Stonesjtu";
     repo = "pytorch_memlab";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-46C/2RvzhbHt1IHPmPCrLsIk2D3POhzuADNaXqUe0F4=";
   };
 
@@ -42,8 +42,8 @@ buildPythonPackage rec {
   meta = {
     description = "Simple and accurate CUDA memory management laboratory for pytorch";
     homepage = "https://github.com/Stonesjtu/pytorch_memlab";
-    changelog = "https://github.com/Stonesjtu/pytorch_memlab/releases/tag/${version}";
+    changelog = "https://github.com/Stonesjtu/pytorch_memlab/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jherland ];
   };
-}
+})
