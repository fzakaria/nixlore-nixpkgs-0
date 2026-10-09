From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] maintainers/upgradeGroups/cosmic: init; cosmic-*: set meta.upgradeGroup
Date: Fri, 09 Oct 2026 16:57:02 +0000
Message-ID: <572185.patch.c02789511ce1@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185/commits/c02789511ce17890c10fa921edcb3abeff7c3cb8
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/upgrade-groups.nix                        | 6 ++++++
 pkgs/by-name/co/cosmic-bg/package.nix                 | 1 +
 pkgs/by-name/co/cosmic-comp/package.nix               | 1 +
 pkgs/by-name/co/cosmic-files/package.nix              | 1 +
 pkgs/by-name/co/cosmic-greeter/package.nix            | 1 +
 pkgs/by-name/co/cosmic-icons/package.nix              | 1 +
 pkgs/by-name/co/cosmic-idle/package.nix               | 1 +
 pkgs/by-name/co/cosmic-initial-setup/package.nix      | 1 +
 pkgs/by-name/co/cosmic-launcher/package.nix           | 1 +
 pkgs/by-name/co/cosmic-monitor/package.nix            | 1 +
 pkgs/by-name/co/cosmic-notifications/package.nix      | 1 +
 pkgs/by-name/co/cosmic-osd/package.nix                | 1 +
 pkgs/by-name/co/cosmic-osk/package.nix                | 1 +
 pkgs/by-name/co/cosmic-panel/package.nix              | 1 +
 pkgs/by-name/co/cosmic-player/package.nix             | 1 +
 pkgs/by-name/co/cosmic-protocols/package.nix          | 1 +
 pkgs/by-name/co/cosmic-randr/package.nix              | 1 +
 pkgs/by-name/co/cosmic-reader/package.nix             | 1 +
 pkgs/by-name/co/cosmic-screenshot/package.nix         | 1 +
 pkgs/by-name/co/cosmic-session/package.nix            | 1 +
 pkgs/by-name/co/cosmic-settings-daemon/package.nix    | 1 +
 pkgs/by-name/co/cosmic-settings/package.nix           | 1 +
 pkgs/by-name/co/cosmic-sound-theme/package.nix        | 1 +
 pkgs/by-name/co/cosmic-store/package.nix              | 1 +
 pkgs/by-name/co/cosmic-term/package.nix               | 1 +
 pkgs/by-name/co/cosmic-viewer/package.nix             | 1 +
 pkgs/by-name/co/cosmic-wallpapers/package.nix         | 1 +
 pkgs/by-name/co/cosmic-workspaces-epoch/package.nix   | 1 +
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 1 +
 29 files changed, 34 insertions(+)

diff --git a/maintainers/upgrade-groups.nix b/maintainers/upgrade-groups.nix
index c403a04a895f..e1e6b0a16c19 100644
--- a/maintainers/upgrade-groups.nix
+++ b/maintainers/upgrade-groups.nix
@@ -32,5 +32,11 @@
 */
 lib.mapAttrs (name: value: value // { inherit name; }) {
   # keep-sorted start case=no numeric=no block=yes
+  cosmic = {
+    prTitle = oldPkgs: newPkgs: "Cosmic stable ${newPkgs.cosmic-comp.version}";
+    meta = {
+      teams = with lib.teams; [ cosmic ];
+    };
+  };
   # keep-sorted end
 }
diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index 2876336574f0..15ad8037c1ca 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -80,6 +80,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Applies Background for the COSMIC Desktop Environment";
     license = lib.licenses.mpl20;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
     mainProgram = "cosmic-bg";
   };
diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index 3c9665ec757b..89328ad4283e 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -95,6 +95,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-comp";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
index 2943433a6520..9f5d8e551e0c 100644
--- a/pkgs/by-name/co/cosmic-files/package.nix
+++ b/pkgs/by-name/co/cosmic-files/package.nix
@@ -109,6 +109,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-files";
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
index ba739b950b33..469a490640a4 100644
--- a/pkgs/by-name/co/cosmic-greeter/package.nix
+++ b/pkgs/by-name/co/cosmic-greeter/package.nix
@@ -116,6 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-greeter";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
index 1d71000bfee5..486955a55ab9 100644
--- a/pkgs/by-name/co/cosmic-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-icons/package.nix
@@ -51,5 +51,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       cc-by-sa-40
     ];
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-idle/package.nix b/pkgs/by-name/co/cosmic-idle/package.nix
index 162a71d5279b..2a59a3b54213 100644
--- a/pkgs/by-name/co/cosmic-idle/package.nix
+++ b/pkgs/by-name/co/cosmic-idle/package.nix
@@ -76,6 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-idle";
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
   };
diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
index 2c3f44295b71..80075ea4a2f3 100644
--- a/pkgs/by-name/co/cosmic-initial-setup/package.nix
+++ b/pkgs/by-name/co/cosmic-initial-setup/package.nix
@@ -105,5 +105,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-initial-setup";
     platforms = lib.platforms.linux;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
index 8bf4bd59a639..f67d31c560ff 100644
--- a/pkgs/by-name/co/cosmic-launcher/package.nix
+++ b/pkgs/by-name/co/cosmic-launcher/package.nix
@@ -74,5 +74,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
     platforms = lib.platforms.linux;
+    upgradeGroup = lib.upgradeGroups.cosmic;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-monitor/package.nix b/pkgs/by-name/co/cosmic-monitor/package.nix
index 09d08dc5af73..70c2c3fb2be6 100644
--- a/pkgs/by-name/co/cosmic-monitor/package.nix
+++ b/pkgs/by-name/co/cosmic-monitor/package.nix
@@ -70,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-monitor";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-notifications/package.nix b/pkgs/by-name/co/cosmic-notifications/package.nix
index a5646e510ec2..d7eec26fc1b2 100644
--- a/pkgs/by-name/co/cosmic-notifications/package.nix
+++ b/pkgs/by-name/co/cosmic-notifications/package.nix
@@ -70,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-notifications";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
index 4b7947a56009..5baf8edb6833 100644
--- a/pkgs/by-name/co/cosmic-osd/package.nix
+++ b/pkgs/by-name/co/cosmic-osd/package.nix
@@ -81,6 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-osd";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-osk/package.nix b/pkgs/by-name/co/cosmic-osk/package.nix
index 56af23f9fecd..7605ae2a359e 100644
--- a/pkgs/by-name/co/cosmic-osk/package.nix
+++ b/pkgs/by-name/co/cosmic-osk/package.nix
@@ -72,6 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-osk";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-panel/package.nix b/pkgs/by-name/co/cosmic-panel/package.nix
index 81926f2c87f6..8085aa6458a5 100644
--- a/pkgs/by-name/co/cosmic-panel/package.nix
+++ b/pkgs/by-name/co/cosmic-panel/package.nix
@@ -67,6 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-panel";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index d8d7d39023d6..5b9f3a536aa5 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -101,6 +101,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Media player for the COSMIC Desktop Environment";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
     mainProgram = "cosmic-player";
   };
diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
index cacb6a5fc4e0..fb93509a48d4 100644
--- a/pkgs/by-name/co/cosmic-protocols/package.nix
+++ b/pkgs/by-name/co/cosmic-protocols/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation {
       gpl3Only
     ];
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/co/cosmic-randr/package.nix b/pkgs/by-name/co/cosmic-randr/package.nix
index c5c5140318fb..5b49a9f1d147 100644
--- a/pkgs/by-name/co/cosmic-randr/package.nix
+++ b/pkgs/by-name/co/cosmic-randr/package.nix
@@ -69,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Library and utility for displaying and configuring Wayland outputs";
     license = lib.licenses.mpl20;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
     mainProgram = "cosmic-randr";
   };
diff --git a/pkgs/by-name/co/cosmic-reader/package.nix b/pkgs/by-name/co/cosmic-reader/package.nix
index ae74707dcd45..019c605066c3 100644
--- a/pkgs/by-name/co/cosmic-reader/package.nix
+++ b/pkgs/by-name/co/cosmic-reader/package.nix
@@ -86,5 +86,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-reader";
     platforms = lib.platforms.linux;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-screenshot/package.nix b/pkgs/by-name/co/cosmic-screenshot/package.nix
index b301f6132120..2a82fcebf71a 100644
--- a/pkgs/by-name/co/cosmic-screenshot/package.nix
+++ b/pkgs/by-name/co/cosmic-screenshot/package.nix
@@ -65,6 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Screenshot tool for the COSMIC Desktop Environment";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
     mainProgram = "cosmic-screenshot";
   };
diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index abd6fecd8999..9218f9093437 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -88,6 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-session";
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index 059a4abcc6ed..88288f8d9e49 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -96,6 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-settings-daemon";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
index c5b0a50ae3d9..0b9662f51f44 100644
--- a/pkgs/by-name/co/cosmic-settings/package.nix
+++ b/pkgs/by-name/co/cosmic-settings/package.nix
@@ -111,6 +111,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-settings";
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-sound-theme/package.nix b/pkgs/by-name/co/cosmic-sound-theme/package.nix
index cf92051568e5..f0e6d040bcf4 100644
--- a/pkgs/by-name/co/cosmic-sound-theme/package.nix
+++ b/pkgs/by-name/co/cosmic-sound-theme/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/pop-os/cosmic-sound-theme";
     license = lib.licenses.cc-by-sa-40;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-store/package.nix b/pkgs/by-name/co/cosmic-store/package.nix
index cea31f3bcbc2..f556362846ff 100644
--- a/pkgs/by-name/co/cosmic-store/package.nix
+++ b/pkgs/by-name/co/cosmic-store/package.nix
@@ -79,6 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "App Store for the COSMIC Desktop Environment";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index 415183bc7b9d..f70fe7ee5e54 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -79,6 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Terminal for the COSMIC Desktop Environment";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
     mainProgram = "cosmic-term";
   };
diff --git a/pkgs/by-name/co/cosmic-viewer/package.nix b/pkgs/by-name/co/cosmic-viewer/package.nix
index 9ae4975a6a1f..378f35f09566 100644
--- a/pkgs/by-name/co/cosmic-viewer/package.nix
+++ b/pkgs/by-name/co/cosmic-viewer/package.nix
@@ -53,5 +53,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-viewer";
     platforms = lib.platforms.linux;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
index 090763053e9b..1ee94e797848 100644
--- a/pkgs/by-name/co/cosmic-wallpapers/package.nix
+++ b/pkgs/by-name/co/cosmic-wallpapers/package.nix
@@ -49,6 +49,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         publicDomain
       ];
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
index 8a766cc13aec..9fba15c6dc79 100644
--- a/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
+++ b/pkgs/by-name/co/cosmic-workspaces-epoch/package.nix
@@ -71,6 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "cosmic-workspaces";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 33cf70f81e77..f5e962d94f72 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -93,6 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "XDG Desktop Portal for the COSMIC Desktop Environment";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
+    upgradeGroup = lib.upgradeGroups.cosmic;
     mainProgram = "xdg-desktop-portal-cosmic";
     platforms = lib.platforms.linux;
   };
