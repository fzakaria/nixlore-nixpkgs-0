From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-caps-viewer: 4.11 -> 4.12
Date: Fri, 31 Jul 2026 14:07:06 +0000
Message-ID: <547766.patch.d9d8d8d437f2@nixpkgs.nixlore.dev>
In-Reply-To: <547766@nixpkgs.nixlore.dev>
References: <547766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547766/commits/d9d8d8d437f2fe6790a47cd513cecfcf62f1ac28
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/SaschaWillems/VulkanCapsViewer/releases/tag/4.12
---
 .../Fix-darwin-metal-layer.patch                | 17 -----------------
 pkgs/by-name/vu/vulkan-caps-viewer/package.nix  | 11 ++---------
 2 files changed, 2 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/vu/vulkan-caps-viewer/Fix-darwin-metal-layer.patch

diff --git a/pkgs/by-name/vu/vulkan-caps-viewer/Fix-darwin-metal-layer.patch b/pkgs/by-name/vu/vulkan-caps-viewer/Fix-darwin-metal-layer.patch
deleted file mode 100644
index fd59563a9b08..000000000000
--- a/pkgs/by-name/vu/vulkan-caps-viewer/Fix-darwin-metal-layer.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/appleutils.mm b/appleutils.mm
-index 52058b5..afc568f 100644
---- a/appleutils.mm
-+++ b/appleutils.mm
-@@ -45,7 +45,11 @@ extern "C" void *makeViewMetalCompatible(void* handle)
-     NSView* view = (__bridge NSView*)handle;
-     assert([view isKindOfClass:[NSView class]]);
- 
--    void *pLayer = (__bridge void *)view.layer;
-+    // In Qt 6.10+, the window has an intermediate QContainerLayer in which
-+    // the actual Metal CALayer is nested.
-+    // https://github.com/qt/qtbase/commit/0bdbf4688e4265a1ddf42efbe4c780770809d365
-+    id containerLayer = view.layer;
-+    void *pLayer = (__bridge void*)[containerLayer contentLayer];
-     return pLayer;
- #endif
- }
diff --git a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
index 97aa395e7692..d9ac2bea404c 100644
--- a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
+++ b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
@@ -13,26 +13,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-caps-viewer";
-  version = "4.11";
+  version = "4.12";
 
   src = fetchFromGitHub {
     owner = "SaschaWillems";
     repo = "VulkanCapsViewer";
     tag = finalAttrs.version;
-    hash = "sha256-Vc4zK1Kurirp+xK7A2D3CC4veJSghE9mS7YzRA3CnHM=";
+    hash = "sha256-sQnqUbpq7AQJBG19aYQy224Kztzm6X3tDr3+SufJNPo=";
     # Note: this derivation strictly requires vulkan-header to be the same it was developed against.
     # To help us, they've put it in a git-submodule.
     # The result will work with any vulkan-loader version.
     fetchSubmodules = true;
   };
 
-  patches = [
-    # In Qt 6.10+, the path of the Metal layer has changed.
-    # Without this patch, the application fails to launch on darwin.
-    # Upstream PR: https://github.com/SaschaWillems/VulkanCapsViewer/pull/270
-    ./Fix-darwin-metal-layer.patch
-  ];
-
   postPatch = ''
     # These paths are appended to the install target, so we strip the /usr/ prefix
     substituteInPlace vulkanCapsViewer.pro \
