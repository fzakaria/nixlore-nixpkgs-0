From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape-extensions.applytransforms: fix version, modernize
Date: Tue, 08 Sep 2026 01:33:44 +0000
Message-ID: <561118.patch.9352895bf850@nixpkgs.nixlore.dev>
In-Reply-To: <561118@nixpkgs.nixlore.dev>
References: <561118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561118/commits/9352895bf85064543ad529fbfca7671197cb9dee
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inkscape/extensions/applytransforms/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix b/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
index 85a45e1826ba..7902306d7b57 100644
--- a/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
@@ -2,23 +2,26 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  python3,
+  python3Packages,
 }:
 
 stdenv.mkDerivation {
   pname = "inkscape-applytransforms";
-  version = "0.pre+unstable=2021-05-11";
+  version = "0-unstable-2021-05-11";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Klowner";
     repo = "inkscape-applytransforms";
     rev = "5b3ed4af0fb66e399e686fc2b649b56db84f6042";
-    sha256 = "XWwkuw+Um/cflRWjIeIgQUxJLrk2DLDmx7K+pMWvIlI=";
+    hash = "sha256-XWwkuw+Um/cflRWjIeIgQUxJLrk2DLDmx7K+pMWvIlI=";
   };
 
   nativeCheckInputs = [
-    python3.pkgs.inkex
-    python3.pkgs.pytestCheckHook
+    python3Packages.inkex
+    python3Packages.pytestCheckHook
   ];
 
   dontBuild = true;
