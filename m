From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] openttd: use in-tree openmsx
Date: Tue, 17 Nov 2026 08:36:32 +0000
Message-ID: <589395.patch.162741f13e54@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395/commits/162741f13e54ccf5cf2f59b0b2fe0459a3416b10
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index c29dc40c5ade..42f57509589f 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -21,6 +21,7 @@
   withOpenGFX ? true,
   openttd-opensfx,
   withOpenSFX ? true,
+  openttd-openmsx,
   withOpenMSX ? true,
   withFluidSynth ? true,
   fluidsynth,
@@ -41,11 +42,6 @@
 }:
 
 let
-  openmsx = fetchzip {
-    url = "https://cdn.openttd.org/openmsx-releases/0.4.2/openmsx-0.4.2-all.zip";
-    hash = "sha256-ysNFIvo7iaLN8XoaeZuZQFLpBZlYUDLDg7rH6TabaHY=";
-  };
-
   # OpenTTD builds and uses some of its own tools during the build and we need those to be available for cross-compilation.
   # Build the tools for buildPlatform with minimal dependencies, using the "OPTION_TOOLS_ONLY" flag.
   crossTools = buildPackages.openttd.overrideAttrs (oldAttrs: {
@@ -123,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp ${openttd-opensfx}/*.tar $out/share/games/openttd/baseset
     ''
     + lib.optionalString withOpenMSX ''
-      tar -xf ${openmsx}/*.tar -C $out/share/games/openttd/baseset
+      cp -r ${openttd-openmsx}/* $out/share/games/openttd/baseset
     '';
 
   meta = {
