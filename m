From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] maintainers/team-list: add stardust-xr team; stardust-xr-*: make use of stardust-xr team for maintainers
Date: Sat, 18 Jul 2026 08:41:34 +0000
Message-ID: <543162.patch.8099b3f7d77e@nixpkgs.nixlore.dev>
In-Reply-To: <543162@nixpkgs.nixlore.dev>
References: <543162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543162/commits/8099b3f7d77e24226c0bbf19fcc66d0af6f20428
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 802b3a1e170d1832b4321d0adfa3a72aa16381c7)
---
 maintainers/team-list.nix                          | 9 +++++++++
 pkgs/by-name/st/stardust-xr-atmosphere/package.nix | 5 +----
 pkgs/by-name/st/stardust-xr-flatland/package.nix   | 5 +----
 pkgs/by-name/st/stardust-xr-gravity/package.nix    | 5 +----
 pkgs/by-name/st/stardust-xr-protostar/package.nix  | 5 +----
 pkgs/by-name/st/stardust-xr-server/package.nix     | 5 +----
 6 files changed, 14 insertions(+), 20 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4781b38d3f29..0e76eddde484 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -713,6 +713,15 @@ with lib.maintainers;
     github = "security-review";
   };
 
+  stardust-xr = {
+    members = [
+      pandapip1
+      technobaboo
+    ];
+    scope = "Maintain Stardust XR packages";
+    shortName = "StardustXR";
+  };
+
   stdenv = {
     enableFeatureFreezePing = true;
     github = "stdenv";
diff --git a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
index 0c8d4703784c..bb8ac5ba67e6 100644
--- a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
+++ b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
@@ -36,10 +36,7 @@ rustPlatform.buildRustPackage {
     homepage = "https://stardustxr.org";
     license = lib.licenses.mit;
     mainProgram = "atmosphere";
-    maintainers = with lib.maintainers; [
-      pandapip1
-      technobaboo
-    ];
+    teams = with lib.teams; [ stardust-xr ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/st/stardust-xr-flatland/package.nix b/pkgs/by-name/st/stardust-xr-flatland/package.nix
index 18e6eb4136e0..803ba5f7dde5 100644
--- a/pkgs/by-name/st/stardust-xr-flatland/package.nix
+++ b/pkgs/by-name/st/stardust-xr-flatland/package.nix
@@ -29,10 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://stardustxr.org";
     license = lib.licenses.mit;
     mainProgram = "flatland";
-    maintainers = with lib.maintainers; [
-      pandapip1
-      technobaboo
-    ];
+    teams = with lib.teams; [ stardust-xr ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index d45ce8f3f678..5164eed4a06b 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -27,10 +27,7 @@ rustPlatform.buildRustPackage {
     homepage = "https://stardustxr.org";
     license = lib.licenses.mit;
     mainProgram = "gravity";
-    maintainers = with lib.maintainers; [
-      pandapip1
-      technobaboo
-    ];
+    teams = with lib.teams; [ stardust-xr ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/st/stardust-xr-protostar/package.nix b/pkgs/by-name/st/stardust-xr-protostar/package.nix
index fab18684e814..8626fdebf795 100644
--- a/pkgs/by-name/st/stardust-xr-protostar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-protostar/package.nix
@@ -47,10 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Prototype application launchers for Stardust XR";
     homepage = "https://stardustxr.org";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      pandapip1
-      technobaboo
-    ];
+    teams = with lib.teams; [ stardust-xr ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
index ea56ff8bd4cb..a442071e4def 100644
--- a/pkgs/by-name/st/stardust-xr-server/package.nix
+++ b/pkgs/by-name/st/stardust-xr-server/package.nix
@@ -58,10 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/StardustXR/server/releases";
     license = lib.licenses.gpl2Plus;
     mainProgram = "stardust-xr-server";
-    maintainers = with lib.maintainers; [
-      pandapip1
-      technobaboo
-    ];
+    teams = with lib.teams; [ stardust-xr ];
     platforms = lib.platforms.linux;
   };
 })
