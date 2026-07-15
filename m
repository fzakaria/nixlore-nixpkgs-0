From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hyprlandPlugins.imgborders: fix build
Date: Wed, 15 Jul 2026 22:06:37 +0000
Message-ID: <542385.patch.7a9c1e3ccc13@nixpkgs.nixlore.dev>
In-Reply-To: <542385@nixpkgs.nixlore.dev>
References: <542385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542385/commits/7a9c1e3ccc135a3a8570a65dc6f1fcff2ed5becb
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.6-sol-high
---
 .../hyprwm/hyprland-plugins/imgborders.nix    | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix
index f7e387354ced..ff1811eb2b09 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/imgborders.nix
@@ -5,31 +5,22 @@
   cmake,
   nix-update-script,
 }:
-mkHyprlandPlugin (finalAttrs: {
+mkHyprlandPlugin {
   pluginName = "imgborders";
-  version = "1.0.1";
+  version = "1.0.2-unstable-2026-05-17";
 
   src = fetchFromCodeberg {
     owner = "zacoons";
     repo = "imgborders";
-    tag = finalAttrs.version;
-    hash = "sha256-fCzz4gh8pd7J6KQJB/avYcS0Z7NYpxjznPMtOwypPSQ=";
+    rev = "a20b4d36d01f82823ba3749db95c91743d26f656";
+    hash = "sha256-e3PiaR7G6l/lMJ41xtSPcfMKhZcx8UHj13lr0u+8JAk=";
   };
 
   nativeBuildInputs = [
     cmake
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib
-    mv imgborders.so $out/lib/libimgborders.so
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     homepage = "https://codeberg.org/zacoons/imgborders";
@@ -39,4 +30,4 @@ mkHyprlandPlugin (finalAttrs: {
       mrdev023
     ];
   };
-})
+}
