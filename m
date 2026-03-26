From: "Danny Breyfogle" <27653146+dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: enable touchpad navigation gestures
Date: Thu, 26 Mar 2026 20:51:15 +0000
Message-ID: <503848.patch.27f6291ed5f8@nixpkgs.nixlore.dev>
In-Reply-To: <503848@nixpkgs.nixlore.dev>
References: <503848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503848/commits/27f6291ed5f8e550512b50f05c8f5e97a056f36c
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brave/make-brave.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 35c3ea7e109e..2535ef17f8f8 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -144,12 +144,14 @@ let
   rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
   binpath = makeBinPath deps;
 
-  enableFeatures =
-    optionals enableVideoAcceleration [
-      "AcceleratedVideoDecodeLinuxGL"
-      "AcceleratedVideoEncoder"
-    ]
-    ++ optional enableVulkan "Vulkan";
+  enableFeatures = [
+    "TouchpadOverscrollHistoryNavigation"
+  ]
+  ++ optionals enableVideoAcceleration [
+    "AcceleratedVideoDecodeLinuxGL"
+    "AcceleratedVideoEncoder"
+  ]
+  ++ optional enableVulkan "Vulkan";
 
   disableFeatures = [
     "OutdatedBuildDetector"
