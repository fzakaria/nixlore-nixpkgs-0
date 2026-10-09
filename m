From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nugget-doom: modernize
Date: Fri, 09 Oct 2026 21:48:57 +0000
Message-ID: <572264.patch.0d4f3af69e6f@nixpkgs.nixlore.dev>
In-Reply-To: <572264@nixpkgs.nixlore.dev>
References: <572264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572264/commits/0d4f3af69e6ffd89789e9287dfab919fda033011
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nugget-doom/package.nix | 35 +++++++++++++++++--------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/nu/nugget-doom/package.nix b/pkgs/by-name/nu/nugget-doom/package.nix
index a2c53d92c399..954f66aaccf5 100644
--- a/pkgs/by-name/nu/nugget-doom/package.nix
+++ b/pkgs/by-name/nu/nugget-doom/package.nix
@@ -2,23 +2,29 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
-  python3,
-  SDL2,
-  SDL2_net,
   alsa-lib,
+  cmake,
+  discord-rpc,
   fluidsynth,
   libebur128,
   libsndfile,
   libxmp,
+  nix-update-script,
   openal,
+  python3,
+  sdl3,
+  versionCheckHook,
   yyjson,
-  nix-update-script,
+  withDiscordRpc ? true,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "nugget-doom";
   version = "6.0.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "MrAlaux";
     repo = "Nugget-Doom";
@@ -32,17 +38,25 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL2
-    SDL2_net
-    alsa-lib
+    sdl3
     fluidsynth
     libebur128
     libsndfile
     libxmp
     openal
     yyjson
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
+  ++ lib.optionals withDiscordRpc [ discord-rpc ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_DISCORD_RPC" withDiscordRpc)
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
@@ -53,10 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Doom source port forked from Woof! with additional features";
     homepage = "https://github.com/MrAlaux/Nugget-Doom";
-    changelog = "https://github.com/MrAlaux/Nugget-Doom/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/MrAlaux/Nugget-Doom/releases/tag/nugget-doom-${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ bandithedoge ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "nugget-doom";
-    platforms = with lib.platforms; linux ++ darwin ++ windows;
   };
 })
