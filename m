From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.imagecodecs: use finalAttrs
Date: Mon, 02 Nov 2026 06:25:02 +0000
Message-ID: <582105.patch.8f0a171c91a6@nixpkgs.nixlore.dev>
In-Reply-To: <582105@nixpkgs.nixlore.dev>
References: <582105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582105/commits/8f0a171c91a629dc1b39e25be2c9e78eb222dacc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imagecodecs/default.nix          | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/imagecodecs/default.nix b/pkgs/development/python-modules/imagecodecs/default.nix
index 92afe55669d3..92cbec2e673d 100644
--- a/pkgs/development/python-modules/imagecodecs/default.nix
+++ b/pkgs/development/python-modules/imagecodecs/default.nix
@@ -30,18 +30,15 @@
   pytestCheckHook,
 }:
 
-let
-  version = "2026.10.10";
-in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "imagecodecs";
-  inherit version;
+  version = "2026.10.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cgohlke";
     repo = "imagecodecs";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-PGctU16wv0bisjJ8JwZxfUrIMzU9lR0A+pnvoBl2SY4=";
   };
 
@@ -111,8 +108,8 @@ buildPythonPackage rec {
   meta = {
     description = "Image transformation, compression, and decompression codecs";
     homepage = "https://github.com/cgohlke/imagecodecs";
-    changelog = "https://github.com/cgohlke/imagecodecs/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/cgohlke/imagecodecs/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ yzx9 ];
   };
-}
+})
