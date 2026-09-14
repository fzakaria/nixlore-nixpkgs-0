From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron_44-bin: fix build
Date: Mon, 14 Sep 2026 15:36:19 +0000
Message-ID: <563260.patch.b3041dc18afe@nixpkgs.nixlore.dev>
In-Reply-To: <563260@nixpkgs.nixlore.dev>
References: <563260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563260/commits/b3041dc18afe5078fc99feeb7c2c3384447e809a
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron 44+ no longer ships libGLESv2 / libEGL, so we no longer need to
patchelf it. chromium statically links against libGL / vulkan-loader.

See Breaking Changes in https://github.com/electron/electron/releases/tag/v44.0.0
---
 pkgs/development/tools/electron/binary/generic.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 292944229862..48825be4f3e7 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -168,6 +168,12 @@ let
         $out/libexec/electron/electron \
         $out/libexec/electron/chrome_crashpad_handler
 
+      # replace bundled vulkan-loader
+      rm "$out/libexec/electron/libvulkan.so.1"
+      ln -s -t "$out/libexec/electron" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
+
+    ''
+    + lib.optionalString (lib.versionOlder version "44") ''
       # patch libANGLE
       patchelf \
         --set-rpath "${
@@ -178,10 +184,6 @@ let
           ]
         }" \
         $out/libexec/electron/lib*GL*
-
-      # replace bundled vulkan-loader
-      rm "$out/libexec/electron/libvulkan.so.1"
-      ln -s -t "$out/libexec/electron" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
     '';
 
     passthru.dist = finalAttrs.finalPackage + "/libexec/electron";
