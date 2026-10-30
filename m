From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] jellyfin-mpv-shim: fix licenses
Date: Fri, 30 Oct 2026 15:50:05 +0000
Message-ID: <581026.patch.64d630d7a010@nixpkgs.nixlore.dev>
In-Reply-To: <581026@nixpkgs.nixlore.dev>
References: <581026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581026/commits/64d630d7a010c3a73db1830fa90b06c5a8fc6225
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index a76a11f93037..6fc1f51d7531 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -96,19 +96,18 @@ python3Packages.buildPythonApplication rec {
       advanced features, such as bulk subtitle updates and launching commands on events.
     '';
     changelog = "https://github.com/jellyfin/jellyfin-mpv-shim/releases/tag/v${version}";
-    license = with lib.licenses; [
-      # jellyfin-mpv-shim
-      gpl3Only
-      mit
-
-      # shader-pack licenses (github:iwalton3/default-shader-pack)
-      # KrigBilateral, SSimDownscaler, NNEDI3
-      gpl3Plus
-      # Anime4K, FSRCNNX
-      mit
-      # Static Grain
-      unlicense
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        # jellyfin-mpv-shim
+        gpl3Plus
+        # jellyfin-mpv-shim, and the Anime4K, NVIDIA Image Scaling, AMD FSR, AMD CAS and ArtCNN shaders
+        mit
+        # KrigBilateral, SSimDownscaler, NNEDI3 and FSRCNNX shaders
+        lgpl3Plus
+        # Static Grain and Anime4K AutoDownscalePre shaders
+        unlicense
+      ];
     maintainers = with lib.maintainers; [
       connor-grady
       jojosch
