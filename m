From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkLibretroCore: make retroarch dependency optional
Date: Tue, 02 Jun 2026 19:01:51 +0000
Message-ID: <527255.patch.285a060966b9@nixpkgs.nixlore.dev>
In-Reply-To: <527255@nixpkgs.nixlore.dev>
References: <527255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527255/commits/285a060966b97edc58d3a66a1bb7909470d2aee2
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libretroPackages/mkLibretroCore.nix     | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
index f9679c7c11df..32e86ae98316 100644
--- a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
+++ b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
@@ -15,6 +15,7 @@ lib.extendMkDerivation {
     "core"
     "extraBuildInputs"
     "extraNativeBuildInputs"
+    "includeRetroArch"
     "libretroCore"
     "normalizeCore"
   ];
@@ -36,6 +37,8 @@ lib.extendMkDerivation {
       ## The core filename is derived from the core name
       ## Setting `normalizeCore` to `true` will convert `-` to `_` on the core filename
       normalizeCore ? true,
+      ## Whether to include a wrapper script which launches this core with RetroArch
+      includeRetroArch ? true,
       ...
     }:
     let
@@ -48,9 +51,14 @@ lib.extendMkDerivation {
       pname = "libretro-${core}";
 
       buildInputs = [ zlib ] ++ extraBuildInputs;
-      nativeBuildInputs = [ makeWrapper ] ++ extraNativeBuildInputs;
+      nativeBuildInputs = lib.optional finalAttrs.includeRetroArch makeWrapper ++ extraNativeBuildInputs;
 
-      inherit enableParallelBuilding makefile strictDeps;
+      inherit
+        enableParallelBuilding
+        includeRetroArch
+        makefile
+        strictDeps
+        ;
 
       makeFlags = [
         "platform=${
@@ -77,8 +85,12 @@ lib.extendMkDerivation {
         runHook preInstall
 
         install -Dt ${coreDir} ${coreFilename}
+      ''
+      + lib.optionalString finalAttrs.includeRetroArch ''
         makeWrapper ${retroarch-bare}/bin/retroarch $out/bin/${mainProgram} \
           --add-flags "-L ${coreDir}/${coreFilename}"
+      ''
+      + ''
 
         runHook postInstall
       '';
@@ -92,10 +104,10 @@ lib.extendMkDerivation {
       // passthru;
 
       meta = {
-        inherit mainProgram;
         inherit (retroarch-bare.meta) platforms;
         teams = [ lib.teams.libretro ];
       }
+      // lib.optionalAttrs finalAttrs.includeRetroArch { inherit mainProgram; }
       // meta;
     };
 }
