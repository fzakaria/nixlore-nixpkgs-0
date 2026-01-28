From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 28 Jan 2026 14:17:54 +0000
Message-ID: <483099.c3811573603@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3811573603
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update: I was able to solve the `libpci missing` part, but the `libEGL missing` part remains.

Patch:
```patch
diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index d77bfc2688ca..fb1c2dd8b6ec 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -14,6 +14,8 @@
   firefox-esr-140-unwrapped,
   makeDesktopItem,
   copyDesktopItems,
+  makeWrapper,
+  pciutils,
   nix-update-script,
   xvfb-run,
   doCheck ? false,
@@ -171,6 +173,7 @@ buildNpmPackage (finalAttrs: {
     gawk
     rsync
     copyDesktopItems
+    makeWrapper
   ];
 
   patches = [
@@ -278,8 +281,10 @@ buildNpmPackage (finalAttrs: {
       mkdir -p $out/lib/ $out/bin/
       cp -r app/staging/*/. $out/lib/
 
-      # Add binary to bin/
-      ln -s ../lib/zotero $out/bin/zotero
+      # Add binary to bin/ and provide required libraries
+      makeWrapper $out/lib/zotero $out/bin/zotero --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [ pciutils ]
+      }
 
       # Install icons
       for size in 32 64 128; do
```

This results in the following log output for me:
```
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.272055) [GFX1-]: glxtest: libEGL missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.272055) |[1][GFX1-]: glxtest: EGL test failed (t=0.272055) [GFX1-]: glxtest: EGL test failed
Missing chrome or resource URL: chrome://zotero/skin/16/white/loading.svg
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.272055) |[1][GFX1-]: glxtest: EGL test failed (t=0.272055) |[2][GFX1-]: RenderCompositorSWGL failed mapping default framebuffer, no dt (t=8.51807) [GFX1-]: RenderCompositorSWGL failed mapping default framebuffer, no dt
```

I tried to add all the following packages from firefox-wrapper (and the `lib64` path as well), without success:
udev libva libgbm libnotify libxscrnsaver cups vulkan-loader libcanberra-gtk3 wayland mesa
