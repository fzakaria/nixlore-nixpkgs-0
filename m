From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] easyeffects: add wrapGAppsNoGuiHook
Date: Wed, 03 Dec 2025 23:26:10 +0000
Message-ID: <467642.patch.f9a5d8e86e34@nixpkgs.nixlore.dev>
In-Reply-To: <467642@nixpkgs.nixlore.dev>
References: <467642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467642/commits/f9a5d8e86e3496dc4dfe9c604abf3757b6447702
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyeffects/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index 1a6ff1d46b00..ebd59cc7ca31 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -36,6 +36,7 @@
   webrtc-audio-processing,
   zam-plugins,
   zita-convolver,
+  wrapGAppsNoGuiHook,
 }:
 
 let
@@ -78,9 +79,12 @@ stdenv.mkDerivation rec {
     intltool
     ninja
     pkg-config
+    wrapGAppsNoGuiHook
     wrapQtAppsHook
   ];
 
+  dontWrapGApps = true;
+
   buildInputs = [
     appstream-qt
     breeze
@@ -135,6 +139,7 @@ stdenv.mkDerivation rec {
     in
     ''
       qtWrapperArgs+=(
+        "''${gappsWrapperArgs[@]}"
         --set LV2_PATH "${lib.makeSearchPath "lib/lv2" lv2Plugins}"
         --set LADSPA_PATH "${lib.makeSearchPath "lib/ladspa" ladspaPlugins}"
       )
