From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.numpy-groupies: structuredAttrs and finalAttrs
Date: Mon, 05 Oct 2026 21:15:15 +0000
Message-ID: <570631.patch.b39946af0586@nixpkgs.nixlore.dev>
In-Reply-To: <570631@nixpkgs.nixlore.dev>
References: <570631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570631/commits/b39946af0586f09d3dc609c9123fae48938a070d
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy-groupies/default.nix          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
index 6b749eb3c09e..24753da32bf6 100644
--- a/pkgs/development/python-modules/numpy-groupies/default.nix
+++ b/pkgs/development/python-modules/numpy-groupies/default.nix
@@ -10,15 +10,17 @@
   pandas,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "numpy-groupies";
   version = "0.12.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ml31415";
     repo = "numpy-groupies";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-18BarAUWq2ith7nB/o9oqi7zCH5pRY2nSY9go7I2AiA=";
   };
 
@@ -39,9 +41,9 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/ml31415/numpy-groupies";
-    changelog = "https://github.com/ml31415/numpy-groupies/releases/tag/${src.tag}";
+    changelog = "https://github.com/ml31415/numpy-groupies/releases/tag/${finalAttrs.version}";
     description = "Optimised tools for group-indexing operations: aggregated sum and more";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ berquist ];
   };
-}
+})
