From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pillow-heif: finalAttrs
Date: Sun, 18 Oct 2026 16:09:08 +0000
Message-ID: <575652.patch.c50938d9ae5c@nixpkgs.nixlore.dev>
In-Reply-To: <575652@nixpkgs.nixlore.dev>
References: <575652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575652/commits/c50938d9ae5c57e89d3551c5b84e51d7d3c1e32c
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow-heif/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index e0b5358e03ac..8528ecf786f5 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -25,7 +25,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pillow-heif";
   version = "1.8.1";
   pyproject = true;
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "bigcat88";
     repo = "pillow_heif";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-UO8FlVPlxBAM/8kM9jh+GTCsqLSRSsrEpFdxIG/AxMA=";
   };
 
@@ -95,7 +95,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/bigcat88/pillow_heif/releases/tag/${src.tag}";
+    changelog = "https://github.com/bigcat88/pillow_heif/releases/tag/${finalAttrs.src.tag}";
     description = "Python library for working with HEIF images and plugin for Pillow";
     homepage = "https://github.com/bigcat88/pillow_heif";
     license = with lib.licenses; [
@@ -107,4 +107,4 @@ buildPythonPackage rec {
       kuflierl
     ];
   };
-}
+})
