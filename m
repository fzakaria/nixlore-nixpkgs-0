From: "Tim Dortmann" <git@tdortman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nsight_systems: support new directory structure
Date: Thu, 26 Mar 2026 22:02:07 +0000
Message-ID: <503867.patch.6a78d900f499@nixpkgs.nixlore.dev>
In-Reply-To: <503867@nixpkgs.nixlore.dev>
References: <503867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503867/commits/6a78d900f4997517afcd50cff0e559af94ad18f9
X-GitHub-Login: tdortman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nsight_systems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index 895fd5853341..9c16c19ded5d 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -69,7 +69,7 @@ buildRedist (
     ];
 
     # NOTE(@connorbaker): nsight-exporter and nsight-sys are deprecated scripts wrapping nsys, it's fine to remove them.
-    prePatch = ''
+    prePatch = lib.optionalString (lib.versionOlder finalAttrs.version "2025.5.2.26") ''
       if [[ -d bin ]]; then
         nixLog "Removing bin wrapper scripts"
         for knownWrapper in bin/{nsys{,-ui},nsight-{exporter,sys}}; do
