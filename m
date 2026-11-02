From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bbox: 0.9.4 -> 0.9.4-unstable-2025-10-21
Date: Mon, 02 Nov 2026 00:31:53 +0000
Message-ID: <582027.patch.d422aa6cd8a2@nixpkgs.nixlore.dev>
In-Reply-To: <582027@nixpkgs.nixlore.dev>
References: <582027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582027/commits/d422aa6cd8a202550fc1b04b108f3091f519398c
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds have been broken in Hydra since numpy 2. Upstream has fixed this,
but has not made a release. This bumps to current `main` in the
meantime.
---
 pkgs/development/python-modules/bbox/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
index 771a21fa2a44..dd561e53ee69 100644
--- a/pkgs/development/python-modules/bbox/default.nix
+++ b/pkgs/development/python-modules/bbox/default.nix
@@ -9,19 +9,20 @@
   pillow,
   poetry-core,
   pyquaternion,
+  loguru,
+  hatchling,
 }:
 
 buildPythonPackage {
   pname = "bbox";
-  version = "0.9.4";
+  version = "0.9.4-unstable-2025-10-21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "varunagrawal";
     repo = "bbox";
-    # matches 0.9.4 on PyPi + tests
-    rev = "d3f07ed0e38b6015cf4181e3b3edae6a263f8565";
-    hash = "sha256-FrJ8FhlqwmnEB/QvPlkDfqZncNGPhwY9aagM9yv1LGs=";
+    rev = "ac3bc3036415337722dcaf46ab59f83b38d19828";
+    hash = "sha256-IikvXxIhuZRkODMEiGUsu16GKiwfe62NxE5hOf5OfWk=";
   };
 
   nativeBuildInputs = [ poetry-core ];
@@ -31,9 +32,14 @@ buildPythonPackage {
       --replace-warn round_ round
   '';
 
+  build-system = [
+    hatchling
+  ];
+
   propagatedBuildInputs = [
     pyquaternion
     numpy
+    loguru
   ];
 
   nativeCheckInputs = [
