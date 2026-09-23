From: "Tim Dortmann" <git@tdortman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsight_systems: update boost dependency
Date: Wed, 23 Sep 2026 08:16:28 +0000
Message-ID: <566109.patch.326d207d1344@nixpkgs.nixlore.dev>
In-Reply-To: <566109@nixpkgs.nixlore.dev>
References: <566109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566109/commits/326d207d13444f81624999fb6cb2662b9ccd1feb
X-GitHub-Login: tdortman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nsight_systems.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index 9c16c19ded5d..19ec4db12736 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -1,6 +1,7 @@
 {
   backendStdenv,
   boost178,
+  boost186,
   buildRedist,
   cudaAtLeast,
   e2fsprogs,
@@ -47,6 +48,7 @@ buildRedist (
         lib.getLib qt.qtwayland;
     qtWaylandPlugins = "${qtwayland}/${qt.qtbase.qtPluginPrefix}";
     inherit (qt) wrapQtAppsHook qtwebengine;
+    boost = if cudaAtLeast "13.4" then boost186 else boost178;
   in
   {
     redistName = "cuda";
@@ -110,7 +112,7 @@ buildRedist (
       qt6.qttools
       qtwebengine
       qt6.qtwayland
-      boost178
+      boost
       e2fsprogs
       gst_all_1.gst-plugins-base
       gst_all_1.gstreamer
