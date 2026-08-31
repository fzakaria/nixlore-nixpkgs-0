From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretroPackages: remove meta.hydraPlatforms = [ ];
Date: Mon, 31 Aug 2026 19:33:28 +0000
Message-ID: <558513.patch.66674fdb7a5d@nixpkgs.nixlore.dev>
In-Reply-To: <558513@nixpkgs.nixlore.dev>
References: <558513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558513/commits/66674fdb7a5db1408466d759e23e63ce12fb3010
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/558134#issuecomment-5482618341
---
 pkgs/by-name/li/libretroPackages/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/package.nix b/pkgs/by-name/li/libretroPackages/package.nix
index 7da626224340..68421d74e03e 100644
--- a/pkgs/by-name/li/libretroPackages/package.nix
+++ b/pkgs/by-name/li/libretroPackages/package.nix
@@ -15,19 +15,20 @@ stdenvNoCC.mkDerivation {
   dontUnpack = true;
 
   installPhase = ''
-    echo >&2 "'libretroPackages' is a package set, not an installable package."
-    echo >&2 "Use an individual core instead, e.g., 'libretro.mgba'."
-    exit 1
+    runHook preInstall
+
+    mkdir -p $out
+
+    runHook postInstall
   '';
 
   meta = {
     description = "Dummy package for the libretro package set";
-    hydraPlatforms = [ ];
     # XXX: nixpkgs-merge-bot needs this package to evaluate clearly to allow
     # the individual cores to be merged, and that members that want to merge
     # via bot to be added to this list instead of each individual core.
     platforms = lib.platforms.all;
     teams = [ lib.teams.libretro ];
-    members = [ ];
+    maintainers = [ ];
   };
 }
