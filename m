From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pixel-font-builder: fix build
Date: Sat, 28 Feb 2026 23:12:51 +0000
Message-ID: <495342.patch.773d8ba66aaf@nixpkgs.nixlore.dev>
In-Reply-To: <495342@nixpkgs.nixlore.dev>
References: <495342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495342/commits/773d8ba66aaf4bbc72fa4d8c6486f5bffc8118d7
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchPyPi -> fetchFromGithub, hatchling -> uv-build
---
 .../python-modules/pixel-font-builder/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pixel-font-builder/default.nix b/pkgs/development/python-modules/pixel-font-builder/default.nix
index b4882e65a6b7..8b4494ad72ff 100644
--- a/pkgs/development/python-modules/pixel-font-builder/default.nix
+++ b/pkgs/development/python-modules/pixel-font-builder/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
   nix-update-script,
-  hatchling,
+  uv-build,
   fonttools,
   brotli,
   bdffont,
@@ -17,13 +17,14 @@ buildPythonPackage rec {
   version = "0.0.47";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "pixel_font_builder";
-    inherit version;
-    hash = "sha256-O3HtwoZUp89mUgVMMcAd4CCPFqQpsyqlmug+QgNpgNQ=";
+  src = fetchFromGitHub {
+    owner = "TakWolf";
+    repo = "pixel-font-builder";
+    tag = version;
+    hash = "sha256-a25JKZy5XaBfpeFwH7YnSTY28hQF8dLa/AGEOXHN94I=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [ uv-build ];
 
   dependencies = [
     fonttools
