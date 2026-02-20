From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winePackages: Move `lib.makeExtensible` into `wine-packages.nix`
Date: Fri, 20 Feb 2026 16:52:46 +0000
Message-ID: <492520.patch.bc2bb87c14a4@nixpkgs.nixlore.dev>
In-Reply-To: <492520@nixpkgs.nixlore.dev>
References: <492520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492520/commits/bc2bb87c14a4b6253077db4d34c917cec99c8189
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This simplifies things, and makes allows for nice late binding.
---
 pkgs/top-level/all-packages.nix  |  26 +------
 pkgs/top-level/wine-packages.nix | 130 +++++++++++++++++--------------
 2 files changed, 71 insertions(+), 85 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c425e76621f7..f46e31595f5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12645,31 +12645,7 @@ with pkgs;
 
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
-  winePackagesFor =
-    wineBuild:
-    lib.makeExtensible (
-      self: with self; {
-        callPackage = newScope self;
-
-        inherit wineBuild;
-
-        inherit (callPackage ./wine-packages.nix { })
-          minimal
-          base
-          full
-          stable
-          stableFull
-          unstable
-          unstableFull
-          staging
-          stagingFull
-          wayland
-          waylandFull
-          yabridge
-          fonts
-          ;
-      }
-    );
+  winePackagesFor = wineBuild: callPackage ./wine-packages.nix { inherit wineBuild; };
 
   winePackages = recurseIntoAttrs (winePackagesFor (config.wine.build or "wine32"));
   wine64Packages = recurseIntoAttrs (winePackagesFor "wine64");
diff --git a/pkgs/top-level/wine-packages.nix b/pkgs/top-level/wine-packages.nix
index 627b190bf5d9..93d3ac17ae1b 100644
--- a/pkgs/top-level/wine-packages.nix
+++ b/pkgs/top-level/wine-packages.nix
@@ -2,73 +2,83 @@
   lib,
   stdenv,
   config,
-  callPackage,
+  # not for anything bound in the package set, do note
+  pkgs,
+  newScope,
   wineBuild,
 }:
 
-rec {
-  fonts = callPackage ../applications/emulators/wine/fonts.nix { };
-  minimal = callPackage ../applications/emulators/wine {
-    wineRelease = config.wine.release or "stable";
-    inherit wineBuild;
-  };
+lib.makeExtensible (
+  self:
+  let
+    callPackage = newScope self;
+  in
+  {
+    inherit callPackage wineBuild;
 
-  base = minimal.override {
-    gettextSupport = true;
-    fontconfigSupport = stdenv.hostPlatform.isLinux;
-    alsaSupport = stdenv.hostPlatform.isLinux;
-    openglSupport = true;
-    vulkanSupport = true;
-    tlsSupport = true;
-    cupsSupport = true;
-    dbusSupport = stdenv.hostPlatform.isLinux;
-    cairoSupport = stdenv.hostPlatform.isLinux;
-    cursesSupport = true;
-    saneSupport = stdenv.hostPlatform.isLinux;
-    pulseaudioSupport = config.pulseaudio or stdenv.hostPlatform.isLinux;
-    udevSupport = stdenv.hostPlatform.isLinux;
-    xineramaSupport = stdenv.hostPlatform.isLinux;
-    sdlSupport = true;
-    mingwSupport = true;
-    usbSupport = true;
-    waylandSupport = stdenv.hostPlatform.isLinux;
-    x11Support = stdenv.hostPlatform.isLinux;
-    ffmpegSupport = true;
-  };
+    fonts = callPackage ../applications/emulators/wine/fonts.nix { };
+    minimal = callPackage ../applications/emulators/wine {
+      wineRelease = config.wine.release or "stable";
+      inherit wineBuild;
+    };
 
-  full = base.override {
-    gtkSupport = stdenv.hostPlatform.isLinux;
-    gstreamerSupport = true;
-    openclSupport = true;
-    odbcSupport = true;
-    netapiSupport = stdenv.hostPlatform.isLinux;
-    vaSupport = stdenv.hostPlatform.isLinux;
-    pcapSupport = true;
-    v4lSupport = stdenv.hostPlatform.isLinux;
-    gphoto2Support = true;
-    krb5Support = true;
-    embedInstallers = true;
-  };
+    base = self.minimal.override {
+      gettextSupport = true;
+      fontconfigSupport = stdenv.hostPlatform.isLinux;
+      alsaSupport = stdenv.hostPlatform.isLinux;
+      openglSupport = true;
+      vulkanSupport = true;
+      tlsSupport = true;
+      cupsSupport = true;
+      dbusSupport = stdenv.hostPlatform.isLinux;
+      cairoSupport = stdenv.hostPlatform.isLinux;
+      cursesSupport = true;
+      saneSupport = stdenv.hostPlatform.isLinux;
+      pulseaudioSupport = config.pulseaudio or stdenv.hostPlatform.isLinux;
+      udevSupport = stdenv.hostPlatform.isLinux;
+      xineramaSupport = stdenv.hostPlatform.isLinux;
+      sdlSupport = true;
+      mingwSupport = true;
+      usbSupport = true;
+      waylandSupport = stdenv.hostPlatform.isLinux;
+      x11Support = stdenv.hostPlatform.isLinux;
+      ffmpegSupport = true;
+    };
 
-  stable = base.override { wineRelease = "stable"; };
-  stableFull = full.override { wineRelease = "stable"; };
+    full = self.base.override {
+      gtkSupport = stdenv.hostPlatform.isLinux;
+      gstreamerSupport = true;
+      openclSupport = true;
+      odbcSupport = true;
+      netapiSupport = stdenv.hostPlatform.isLinux;
+      vaSupport = stdenv.hostPlatform.isLinux;
+      pcapSupport = true;
+      v4lSupport = stdenv.hostPlatform.isLinux;
+      gphoto2Support = true;
+      krb5Support = true;
+      embedInstallers = true;
+    };
 
-  unstable = base.override { wineRelease = "unstable"; };
-  unstableFull = full.override { wineRelease = "unstable"; };
+    stable = self.base.override { wineRelease = "stable"; };
+    stableFull = self.full.override { wineRelease = "stable"; };
 
-  staging = base.override { wineRelease = "staging"; };
-  stagingFull = full.override { wineRelease = "staging"; };
+    unstable = self.base.override { wineRelease = "unstable"; };
+    unstableFull = self.full.override { wineRelease = "unstable"; };
 
-  wayland = base.override {
-    x11Support = false;
-  };
-  waylandFull = full.override {
-    x11Support = false;
-  };
+    staging = self.base.override { wineRelease = "staging"; };
+    stagingFull = self.full.override { wineRelease = "staging"; };
 
-  yabridge =
-    let
-      yabridge = base.override { wineRelease = "yabridge"; };
-    in
-    if wineBuild == "wineWow" then yabridge else lib.dontDistribute yabridge;
-}
+    wayland = self.base.override {
+      x11Support = false;
+    };
+    waylandFull = self.full.override {
+      x11Support = false;
+    };
+
+    yabridge =
+      let
+        yabridge = self.base.override { wineRelease = "yabridge"; };
+      in
+      if wineBuild == "wineWow" then yabridge else lib.dontDistribute yabridge;
+  }
+)
