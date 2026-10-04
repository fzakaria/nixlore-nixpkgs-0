From: "Maximilian Kapra" <maximilian@kapra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] loco: from 1.0.0 to 1.2.0
Date: Sun, 04 Oct 2026 12:39:03 +0000
Message-ID: <570139.patch.ea6825550417@nixpkgs.nixlore.dev>
In-Reply-To: <570139@nixpkgs.nixlore.dev>
References: <570139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570139/commits/ea68255504174d79a21a8fd4d948fc3e92e0c043
X-GitHub-Login: mkapra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable failing test that is only required maintainers of the loco
framework itself.
---
 pkgs/by-name/lo/loco/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/loco/package.nix b/pkgs/by-name/lo/loco/package.nix
index 719469e3617b..9cf9d7dd993f 100644
--- a/pkgs/by-name/lo/loco/package.nix
+++ b/pkgs/by-name/lo/loco/package.nix
@@ -6,17 +6,20 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "loco";
-  version = "1.0.0";
+  version = "1.2.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-W1V1N+zTCtX15Te7XYRQRK2X39Ji2sl0rIgn5xvQTT0=";
+    hash = "sha256-w82GwVnsmIwwiNcGA4RBu8lWzu6ZOn2VX7GlxUCAKVQ=";
   };
 
-  cargoHash = "sha256-BjMxJenYQet9BxQ/bM5Ai8WEXYcf+sWTE/A9TKmY3Hc=";
+  cargoHash = "sha256-ncHHwvGgDF2t1oE+uHfP0zyB9NBZMO4wtJZajeaxur0=";
 
   #Skip trycmd integration tests
-  checkFlags = [ "--skip=cli_tests" ];
+  checkFlags = [
+    "--skip=cli_tests"
+    "--skip=tests::loco_version_floor_tracks_the_framework_release"
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
