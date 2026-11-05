From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] knossosnet: format with pedantix
Date: Thu, 05 Nov 2026 04:00:09 +0000
Message-ID: <583452.patch.2a6290f2763a@nixpkgs.nixlore.dev>
In-Reply-To: <583452@nixpkgs.nixlore.dev>
References: <583452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583452/commits/2a6290f2763ab8891817f53caeaff19debf24985
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 54 +++++++++++++-------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index 6d75d0a91e9b..b4f3681d464c 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -1,22 +1,22 @@
 {
-  buildDotnetModule,
+  lib,
+  fetchFromGitHub,
   bash,
+  buildDotnetModule,
+  copyDesktopItems,
   coreutils,
-  fetchFromGitHub,
-  lib,
-  openal,
   dotnetCorePackages,
-  copyDesktopItems,
   makeDesktopItem,
   nix-update-script,
+  openal,
 }:
 
 buildDotnetModule (finalAttrs: {
   pname = "knossosnet";
   version = "1.3.13";
 
-  strictDeps = true;
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "KnossosNET";
@@ -28,56 +28,56 @@ buildDotnetModule (finalAttrs: {
   patches = [ ./dotnet-8-upgrade.patch ];
 
   postPatch = ''
+    # Let appimages be executable
     substituteInPlace Knossos.NET/Classes/KnUtils.cs \
       --replace-fail "\"/bin/bash\"" "\"${lib.getExe bash}\"" \
       --replace-fail "\"chmod -R " "\"${lib.getExe' coreutils "chmod"} -R " \
       --replace-fail "\"chmod {permissions}" "\"${lib.getExe' coreutils "chmod"} {permissions}"
   '';
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  projectFile = "Knossos.NET/Knossos.NET.csproj";
-  nugetDeps = ./deps.json;
-  executables = [ "Knossos.NET" ];
-
-  # IO errors in build due to solution building race
-  enableParallelBuilding = false;
-
-  runtimeDeps = [ openal ];
-
   nativeBuildInputs = [ copyDesktopItems ];
 
+  postInstall = ''
+    for size in 48 64 96 128 256 512; do
+      install -Dm444 packaging/linux/knossos-$size.png \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/knossos.png
+    done
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "knossos";
+      categories = [ "Game" ];
+      comment = "Multi-platform launcher for Freespace 2 Open";
+      desktopName = "Knossos.NET";
       exec = "Knossos.NET";
       icon = "knossos";
-      desktopName = "Knossos.NET";
-      comment = "Multi-platform launcher for Freespace 2 Open";
-      categories = [ "Game" ];
       startupWMClass = "Knossos.NET";
     })
   ];
 
-  postInstall = ''
-    for size in 48 64 96 128 256 512; do
-      install -Dm444 packaging/linux/knossos-$size.png \
-        $out/share/icons/hicolor/"$size"x"$size"/apps/knossos.png
-    done
-  '';
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  # IO errors in build due to solution building race
+  enableParallelBuilding = false;
+  executables = [ "Knossos.NET" ];
+  nugetDeps = ./deps.json;
+  projectFile = "Knossos.NET/Knossos.NET.csproj";
+
+  runtimeDeps = [ openal ];
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/KnossosNET/Knossos.NET/releases/tag/${finalAttrs.src.tag}";
     description = "Multi-platform launcher for Freespace 2 Open";
     homepage = "https://fsnebula.org/knossos/";
+    changelog = "https://github.com/KnossosNET/Knossos.NET/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryNativeCode
     ];
-    mainProgram = "Knossos.NET";
     maintainers = with lib.maintainers; [ cdombroski ];
     platforms = lib.platforms.unix;
+    mainProgram = "Knossos.NET";
   };
 })
