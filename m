From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretroPackages: add meta.{hydraPlatforms,platforms}
Date: Mon, 31 Aug 2026 15:18:05 +0000
Message-ID: <558439.patch.2de6a0c0b2c3@nixpkgs.nixlore.dev>
In-Reply-To: <558439@nixpkgs.nixlore.dev>
References: <558439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558439/commits/2de6a0c0b2c3b922097c8c91791107fd18069f61
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to workaround `@nixpkgs-merge-bot` validations.
---
 pkgs/by-name/li/libretroPackages/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/package.nix b/pkgs/by-name/li/libretroPackages/package.nix
index 3fea67669375..7da626224340 100644
--- a/pkgs/by-name/li/libretroPackages/package.nix
+++ b/pkgs/by-name/li/libretroPackages/package.nix
@@ -15,16 +15,19 @@ stdenvNoCC.mkDerivation {
   dontUnpack = true;
 
   installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-
-    runHook postInstall
+    echo >&2 "'libretroPackages' is a package set, not an installable package."
+    echo >&2 "Use an individual core instead, e.g., 'libretro.mgba'."
+    exit 1
   '';
 
   meta = {
     description = "Dummy package for the libretro package set";
-    platforms = [ ];
+    hydraPlatforms = [ ];
+    # XXX: nixpkgs-merge-bot needs this package to evaluate clearly to allow
+    # the individual cores to be merged, and that members that want to merge
+    # via bot to be added to this list instead of each individual core.
+    platforms = lib.platforms.all;
     teams = [ lib.teams.libretro ];
+    members = [ ];
   };
 }
