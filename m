From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.viser: 1.0.27 -> 1.0.29
Date: Sat, 23 May 2026 23:01:44 +0000
Message-ID: <523480.patch.8c9c2516072a@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/8c9c2516072a6971e62da42e187d684bcdb0c3d8
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/viser-project/viser/releases/tag/v1.0.28
- https://github.com/viser-project/viser/releases/tag/v1.0.29

Diff: https://github.com/viser-project/viser/compare/v1.0.27...v1.0.29
---
 pkgs/development/python-modules/viser/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 8a24fecbd8b6..fa41e4ebe274 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -55,14 +55,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "viser";
-  version = "1.0.27";
+  version = "1.0.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "viser-project";
     repo = "viser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qE9V6KjniKm3vBtf5ger6UHob4go0wTaJnmYtvYqvMc=";
+    hash = "sha256-OeI/aEhJ0k9U2BtDEvwIimNFj74NZLSh4ieKnugn/hk=";
   };
 
   postPatch = ''
@@ -105,15 +105,14 @@ buildPythonPackage (finalAttrs: {
     trimesh
     typing-extensions
     websockets
-    yourdfpy
     zstandard
   ];
 
   optional-dependencies = {
+    urdf = [ yourdfpy ];
     dev = [
       hypothesis
       nodeenv
-      opencv-python
       playwright
       pre-commit
       psutil
@@ -122,7 +121,8 @@ buildPythonPackage (finalAttrs: {
       pytest-playwright
       pytest-xdist
       ruff
-    ];
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.examples;
     examples = [
       gdown
       liblzfse
@@ -134,7 +134,8 @@ buildPythonPackage (finalAttrs: {
       robot-descriptions
       torch
       tyro
-    ];
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.urdf;
   };
 
   nativeCheckInputs = [
