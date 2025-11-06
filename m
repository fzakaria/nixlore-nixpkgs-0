From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gfsubsets: 2024.9.25 -> 2025.11.4
Date: Thu, 06 Nov 2025 20:03:39 +0000
Message-ID: <459246.patch.cd1b8df07343@nixpkgs.nixlore.dev>
In-Reply-To: <459246@nixpkgs.nixlore.dev>
References: <459246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459246/commits/cd1b8df07343322895124783e8b8a861dd5b4b6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gfsubsets/default.nix          | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gfsubsets/default.nix b/pkgs/development/python-modules/gfsubsets/default.nix
index 8572b3182cc9..13f6e574abb5 100644
--- a/pkgs/development/python-modules/gfsubsets/default.nix
+++ b/pkgs/development/python-modules/gfsubsets/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   fonttools,
   importlib-resources,
   setuptools,
@@ -11,12 +11,13 @@
 
 buildPythonPackage rec {
   pname = "gfsubsets";
-  version = "2024.9.25";
-  gitTag = "v2024.02.05";
+  version = "2025.11.04";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-jEuIBNQ89Le3Rbk0W4PLl9LE7rP0IcE6RAzyfhZb7lY=";
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "nam-files";
+    tag = "v${version}";
+    hash = "sha256-mMsmccIuilKeOUjt68etYefibuorjlW32gLcLgV8jxo=";
   };
 
   pyproject = true;
@@ -39,7 +40,7 @@ buildPythonPackage rec {
   meta = {
     description = "Codepoint definitions for the Google Fonts subsetter";
     homepage = "https://github.com/googlefonts/nam-files";
-    changelog = "https://github.com/googlefonts/nam-files/releases/tag/${gitTag}";
+    changelog = "https://github.com/googlefonts/nam-files/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ danc86 ];
   };
