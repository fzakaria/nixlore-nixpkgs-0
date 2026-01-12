From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] famistudio: Add GSettings schemas on Linux
Date: Mon, 12 Jan 2026 11:13:32 +0000
Message-ID: <479309.patch.8cb1220be875@nixpkgs.nixlore.dev>
In-Reply-To: <479309@nixpkgs.nixlore.dev>
References: <479309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479309/commits/8cb1220be87524e65379114da79a0dc3b025e6e8
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native file dialogue needs them.
---
 pkgs/by-name/fa/famistudio/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index 7c690004cc4d..437fe12b4ff7 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -14,6 +14,7 @@
   openal,
   portaudio,
   rtmidi,
+  wrapGAppsHook3,
   _experimental-update-script-combinators,
   gitUpdater,
 }:
@@ -133,11 +134,17 @@ buildDotnetModule (finalAttrs: {
   nugetDeps = ./deps.json;
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
 
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    wrapGAppsHook3
+  ];
+
   runtimeDeps = lib.optionals stdenvNoCC.hostPlatform.isLinux [
     gtk3
     libglvnd
   ];
 
+  dontWrapGApps = true;
+
   executables = [ "FamiStudio" ];
 
   postInstall = ''
@@ -147,11 +154,19 @@ buildDotnetModule (finalAttrs: {
     done
   '';
 
-  postFixup = ''
+  postFixup =
+    # Need GSettings schemas
+    lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+      makeWrapperArgs+=(
+        "''${gappsWrapperArgs[@]}"
+      )
+    ''
     # FFMpeg looked up from PATH
-    wrapProgram $out/bin/FamiStudio \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
-  '';
+    + ''
+      wrapProgram $out/bin/FamiStudio \
+        --prefix PATH : ${lib.makeBinPath [ ffmpeg ]} \
+        ''${makeWrapperArgs[@]}
+    '';
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (gitUpdater { }).command
