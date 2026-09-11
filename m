From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linphonePackages.linphone-desktop: fix crashes on GNOME
Date: Fri, 11 Sep 2026 14:48:57 +0000
Message-ID: <562317.patch.eb4f41986575@nixpkgs.nixlore.dev>
In-Reply-To: <562317@nixpkgs.nixlore.dev>
References: <562317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562317/commits/eb4f41986575414403f55036354fec16476f81fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 02e9e898740d1b62526248753b38eb7008d17054)
---
 .../linphone/linphone-desktop/default.nix                  | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
index 7be34ac3b0b4..0be31b94af5a 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
@@ -24,6 +24,7 @@
   symlinkJoin,
   xercesc,
   zxing-cpp,
+  wrapGAppsHook3,
 }:
 let
   grammars = symlinkJoin {
@@ -99,8 +100,11 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.wrapQtAppsHook
     python3
     doxygen
+    wrapGAppsHook3
   ];
 
+  dontWrapGApps = true;
+
   cmakeFlags = [
     "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
     "-DBUILD_SHARED_LIBS=ON"
@@ -152,7 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
   # those just need to be linked manually below.
   preFixup = ''
     qtWrapperArgs+=(
-      --unset QML2_IMPORT_PATH \
+      "''${gappsWrapperArgs[@]}"
+      --unset QML2_IMPORT_PATH
       --set MEDIASTREAMER_PLUGINS_DIR $out/lib/mediastreamer/plugins
     )
   '';
