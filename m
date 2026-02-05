From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wine: Get rid of unnecessary eta expansion in `default.nix`
Date: Thu, 05 Feb 2026 21:09:11 +0000
Message-ID: <487421.patch.85ed8a0cf115@nixpkgs.nixlore.dev>
In-Reply-To: <487421@nixpkgs.nixlore.dev>
References: <487421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487421/commits/85ed8a0cf115b583896e792d6a624e28e4d1c13e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No point making a function just to call it with a single (tiny) argument
just once!
---
 pkgs/applications/emulators/wine/default.nix | 87 +++++++++-----------
 1 file changed, 41 insertions(+), 46 deletions(-)

diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index 1d34ce36b5b1..af3bb80b02c0 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -47,49 +47,44 @@
   moltenvk, # Allow users to override MoltenVK easily
 }:
 
-let
-  wine-build =
-    build:
-    lib.getAttr build (
-      callPackage ./packages.nix {
-        inherit wineRelease;
-        supportFlags = {
-          inherit
-            alsaSupport
-            cairoSupport
-            cupsSupport
-            cursesSupport
-            dbusSupport
-            embedInstallers
-            fontconfigSupport
-            gettextSupport
-            gphoto2Support
-            gstreamerSupport
-            gtkSupport
-            krb5Support
-            mingwSupport
-            netapiSupport
-            odbcSupport
-            openclSupport
-            openglSupport
-            pcapSupport
-            pulseaudioSupport
-            saneSupport
-            sdlSupport
-            tlsSupport
-            udevSupport
-            usbSupport
-            v4lSupport
-            vaSupport
-            vulkanSupport
-            waylandSupport
-            x11Support
-            ffmpegSupport
-            xineramaSupport
-            ;
-        };
-        inherit moltenvk;
-      }
-    );
-in
-wine-build wineBuild
+lib.getAttr wineBuild (
+  callPackage ./packages.nix {
+    inherit wineRelease;
+    supportFlags = {
+      inherit
+        alsaSupport
+        cairoSupport
+        cupsSupport
+        cursesSupport
+        dbusSupport
+        embedInstallers
+        fontconfigSupport
+        gettextSupport
+        gphoto2Support
+        gstreamerSupport
+        gtkSupport
+        krb5Support
+        mingwSupport
+        netapiSupport
+        odbcSupport
+        openclSupport
+        openglSupport
+        pcapSupport
+        pulseaudioSupport
+        saneSupport
+        sdlSupport
+        tlsSupport
+        udevSupport
+        usbSupport
+        v4lSupport
+        vaSupport
+        vulkanSupport
+        waylandSupport
+        x11Support
+        ffmpegSupport
+        xineramaSupport
+        ;
+    };
+    inherit moltenvk;
+  }
+)
