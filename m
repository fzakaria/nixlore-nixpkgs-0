From: "AnnoyingRains" <annoyingrain5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: Fix updater patch to align with the new updater
Date: Wed, 02 Dec 2026 05:13:44 +0000
Message-ID: <596428.patch.6199c76f81d2@nixpkgs.nixlore.dev>
In-Reply-To: <596428@nixpkgs.nixlore.dev>
References: <596428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596428/commits/6199c76f81d2ab0d375f9202e4fbbb65eac20d17
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored by: Michael Gross <mgrossofficial@gmail.com>
---
 pkgs/by-name/di/discord/linux.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index c7fa52ab5a85..b0185ec2fd77 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -51,6 +51,7 @@
   nspr,
   nss,
   libpulseaudio,
+  jq,
   libcxx,
   systemdLibs,
   atk,
@@ -164,6 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeShellWrapper
     brotli
+    jq
   ]
   ++ lib.optionals (!useFHSEnv) [
     autoPatchelfHook
@@ -244,10 +246,6 @@ stdenv.mkDerivation (finalAttrs: {
         --prefix LD_LIBRARY_PATH : $out/opt/${binaryName}:${addDriverRunpath.driverLink}/lib \
         ${lib.strings.optionalString (!useFHSEnv) "--prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}"} \
         --suffix VK_ADD_DRIVER_FILES : "${addDriverRunpath.driverLink}/share/vulkan/icd.d" \
-        ${lib.strings.optionalString disableUpdates "--run ${lib.getExe finalAttrs.disableBreakingUpdates}"} \
-        --run "${finalAttrs.stageModules} $out/opt/${binaryName}/modules" \
-        --run '[ -t 1 ] || exec > /dev/null 2>&1' \
-        --add-flags ${lib.escapeShellArg commandLineArgs}
 
     ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
     # Without || true the install would fail on case-insensitive filesystems
@@ -261,7 +259,14 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall =
-    lib.strings.optionalString withOpenASAR ''
+    lib.strings.optionalString disableUpdates ''
+      for app in $out/opt/*/; do
+        jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
+          "$app/resources/build_info.json" > build_info.json
+        install -m444 build_info.json "$app/resources/build_info.json"
+      done
+    ''
+    + lib.strings.optionalString withOpenASAR ''
       cp -f ${openasar} $out/opt/${binaryName}/resources/app.asar
     ''
     + lib.strings.optionalString withVencord ''
