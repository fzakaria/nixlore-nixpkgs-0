From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cometx: migrate to finalAttrs
Date: Sat, 25 Jul 2026 17:34:08 +0000
Message-ID: <545695.patch.5f8c3712b0d5@nixpkgs.nixlore.dev>
In-Reply-To: <545695@nixpkgs.nixlore.dev>
References: <545695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545695/commits/5f8c3712b0d5509abed31d54cb12d1f129f6c1b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cometx/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cometx/default.nix b/pkgs/development/python-modules/cometx/default.nix
index 0cdfeb997d22..4c25ae345505 100644
--- a/pkgs/development/python-modules/cometx/default.nix
+++ b/pkgs/development/python-modules/cometx/default.nix
@@ -18,20 +18,20 @@
   boto3,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cometx";
   version = "3.6.8";
-
   pyproject = true;
-  build-system = [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "comet-ml";
     repo = "cometx";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Pcu4KEh3EXXrmyTysxtl2aFj3G4dcqBfrKT1pkPQ4Oo=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     comet-ml
     ipython
@@ -57,9 +57,9 @@ buildPythonPackage rec {
   meta = {
     description = "Open source extensions for the Comet SDK";
     homepage = "https://github.com/comet-ml/comet-sdk-extensions/";
-    changelog = "https://github.com/comet-ml/cometx/releases/tag/${src.tag}";
+    changelog = "https://github.com/comet-ml/cometx/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jherland ];
     mainProgram = "cometx";
   };
-}
+})
