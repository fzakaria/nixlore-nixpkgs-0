From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtabmap: 0.23.2 -> 0.23.8
Date: Sun, 05 Jul 2026 09:25:47 +0000
Message-ID: <538624.patch.944635bbadc7@nixpkgs.nixlore.dev>
In-Reply-To: <538624@nixpkgs.nixlore.dev>
References: <538624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538624/commits/944635bbadc78e219929fb8c71933142d4ed3317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/introlab/rtabmap/compare/0.23.2...0.23.8

Changelog: https://github.com/introlab/rtabmap/releases/tag/0.23.8
---
 pkgs/by-name/rt/rtabmap/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index 37d9f03fa53f..b8dc6c2f8c95 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -41,13 +41,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtabmap";
-  version = "0.23.2";
+  version = "0.23.8";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "introlab";
     repo = "rtabmap";
     tag = finalAttrs.version;
-    hash = "sha256-u9wswlFkGpPgJaBwSddnpv49wBAmkKRwWFO5jQ9/twA=";
+    hash = "sha256-bVy/C6ZQdY7LmMW3vxxM5PCEtY/hBqrNsIdGcEulagU=";
   };
 
   # Fix boost 1.89 compatibility
@@ -107,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Real-Time Appearance-Based 3D Mapping";
     homepage = "https://introlab.github.io/rtabmap/";
-    changelog = "https://github.com/introlab/rtabmap/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/introlab/rtabmap/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ marius851000 ];
     platforms = with lib.platforms; linux;
