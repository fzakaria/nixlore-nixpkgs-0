From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] otb: 10.0-unstable-2025-04-03 -> 10.0-unstable-2025-12-11
Date: Tue, 18 Nov 2025 19:15:53 +0000
Message-ID: <462971.patch.85e73c9580d0@nixpkgs.nixlore.dev>
In-Reply-To: <462971@nixpkgs.nixlore.dev>
References: <462971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462971/commits/85e73c9580d04106396af1bd19ac3708803c8527
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update is adding compatibility with gdal 3.12
---
 pkgs/by-name/ot/otb/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
index 5febf925ebfc..f1b433ee31b0 100644
--- a/pkgs/by-name/ot/otb/package.nix
+++ b/pkgs/by-name/ot/otb/package.nix
@@ -216,22 +216,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "otb";
-  version = "10.0-unstable-2025-04-03";
+  version = "10.0-unstable-2025-12-11";
 
   src = fetchFromGitHub {
     owner = "orfeotoolbox";
     repo = "otb";
-    rev = "93649b68f54975a1a48a0acd49f2602a55fc8032";
-    hash = "sha256-S6yhV//qlKdWWcT9J1p64WuVS0QNepIYTr/t4JvyEwE=";
+    rev = "2dd72c102a0a95794c0cc3e7da1843bc67537f6e";
+    hash = "sha256-dLphF4h/QkO/lSVEmVUPuRRGDU5SRhNLoxXxHWpINbU=";
   };
 
   patches = [
-    # fixes for gdal 10
-    # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/merge_requests/1056
-    (fetchpatch {
-      url = "https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/merge_requests/1056/diffs.patch";
-      hash = "sha256-Zj/wkx0vxn5vqj0hszn7NxoYW1yf63G3HPVKbSdZIOY=";
-    })
     ./1-otb-swig-include-itk.diff
   ];
 
