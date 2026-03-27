From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyworxcloud: migrate to finaAttrs
Date: Fri, 27 Mar 2026 06:35:02 +0000
Message-ID: <503965.patch.7363813f657f@nixpkgs.nixlore.dev>
In-Reply-To: <503965@nixpkgs.nixlore.dev>
References: <503965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503965/commits/7363813f657ffad17508f733076462bb3c3ace4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyworxcloud/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyworxcloud/default.nix b/pkgs/development/python-modules/pyworxcloud/default.nix
index 2d21198b49e0..bf9d52ae2791 100644
--- a/pkgs/development/python-modules/pyworxcloud/default.nix
+++ b/pkgs/development/python-modules/pyworxcloud/default.nix
@@ -11,7 +11,7 @@
   tzdata,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyworxcloud";
   version = "6.1.1";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "MTrab";
     repo = "pyworxcloud";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-z2X0Sj+D9OcrL6tkqNo7pS6wqcmskf4IZENins9c+g4=";
   };
 
@@ -44,11 +44,11 @@ buildPythonPackage rec {
   meta = {
     description = "Module for integrating with Worx Cloud devices";
     homepage = "https://github.com/MTrab/pyworxcloud";
-    changelog = "https://github.com/MTrab/pyworxcloud/releases/tag/${src.tag}";
+    changelog = "https://github.com/MTrab/pyworxcloud/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       gpl3Only
       mit
     ];
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
