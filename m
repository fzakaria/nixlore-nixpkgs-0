From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wine: Delete `default.nix`
Date: Wed, 04 Feb 2026 18:04:50 +0000
Message-ID: <486997.patch.6c978f637268@nixpkgs.nixlore.dev>
In-Reply-To: <486997@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997/commits/6c978f637268efa7f3832dbbe4ccbeb7e45008f0
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is an unncessary wrapper around `base.nix`.
---
 pkgs/applications/emulators/wine/default.nix | 102 -------------
 pkgs/top-level/wine-packages.nix             | 147 ++++++++++++-------
 2 files changed, 92 insertions(+), 157 deletions(-)
 delete mode 100644 pkgs/applications/emulators/wine/default.nix

diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
deleted file mode 100644
index ca3f2e9bbc44..000000000000
--- a/pkgs/applications/emulators/wine/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-## Configuration:
-# Control you default wine config in nixpkgs-config:
-# wine = {
-#   release = "stable"; # "stable", "unstable", "staging", "wayland"
-#   build = "wineWow"; # "wine32", "wine64", "wineWow"
-# };
-# Make additional configurations on demand:
-# wine.override { wineBuild = "wine32"; wineRelease = "staging"; };
-args@{
-  lib,
-  stdenv,
-  callPackage,
-  darwin,
-  wineRelease ? "stable",
-  wineBuild ? if stdenv.hostPlatform.system == "x86_64-linux" then "wineWow" else "wine32",
-  gettextSupport ? false,
-  fontconfigSupport ? false,
-  alsaSupport ? false,
-  gtkSupport ? false,
-  openglSupport ? false,
-  tlsSupport ? false,
-  gstreamerSupport ? false,
-  cupsSupport ? false,
-  dbusSupport ? false,
-  openclSupport ? false,
-  cairoSupport ? false,
-  odbcSupport ? false,
-  netapiSupport ? false,
-  cursesSupport ? false,
-  vaSupport ? false,
-  pcapSupport ? false,
-  v4lSupport ? false,
-  saneSupport ? false,
-  gphoto2Support ? false,
-  krb5Support ? false,
-  pulseaudioSupport ? false,
-  udevSupport ? false,
-  xineramaSupport ? false,
-  vulkanSupport ? false,
-  sdlSupport ? false,
-  usbSupport ? false,
-  mingwSupport ? stdenv.hostPlatform.isDarwin,
-  waylandSupport ? false,
-  x11Support ? false,
-  ffmpegSupport ? false,
-  embedInstallers ? false, # The Mono and Gecko MSI installers
-  moltenvk, # Allow users to override MoltenVK easily
-}:
-
-let
-  sources = callPackage ./sources.nix { };
-
-  supportFlags = lib.filterAttrs (
-    name: _:
-    !builtins.elem name [
-      "lib"
-      "stdenv"
-      "callPackage"
-      "darwin"
-      "wineRelease"
-      "wineBuild"
-    ]
-  ) args;
-
-  # Map user-facing release names to sources, pname suffix, and staging flag
-  releaseInfo = {
-    stable = {
-      src = sources.stable;
-      useStaging = false;
-    };
-    unstable = {
-      src = sources.unstable;
-      useStaging = false;
-    };
-    # Many versions have a "staging" variant, but when we say "staging",
-    # the version we want to use is "unstable".
-    staging = {
-      src = sources.unstable;
-      pnameSuffix = "-staging";
-      useStaging = true;
-    };
-    # "yabridge" enables staging too --- we are not interested in
-    # yabridge without the staging patches applied.
-    yabridge = {
-      src = sources.yabridge;
-      pnameSuffix = "-yabridge";
-      useStaging = true;
-    };
-  };
-
-  baseWine = lib.getAttr wineBuild (
-    callPackage ./packages.nix (releaseInfo.${wineRelease} // supportFlags)
-  );
-in
-if wineRelease == "yabridge" then
-  baseWine.overrideAttrs (old: {
-    env = old.env // {
-      NIX_CFLAGS_COMPILE = "-std=gnu17";
-    };
-  })
-else
-  baseWine
diff --git a/pkgs/top-level/wine-packages.nix b/pkgs/top-level/wine-packages.nix
index 93d3ac17ae1b..bb5ac01815d3 100644
--- a/pkgs/top-level/wine-packages.nix
+++ b/pkgs/top-level/wine-packages.nix
@@ -8,76 +8,113 @@
   wineBuild,
 }:
 
+let
+  sources = import ../applications/emulators/wine/sources.nix { inherit pkgs; };
+
+  baseFlags = {
+    gettextSupport = true;
+    fontconfigSupport = stdenv.hostPlatform.isLinux;
+    alsaSupport = stdenv.hostPlatform.isLinux;
+    openglSupport = true;
+    vulkanSupport = true;
+    tlsSupport = true;
+    cupsSupport = true;
+    dbusSupport = stdenv.hostPlatform.isLinux;
+    cairoSupport = stdenv.hostPlatform.isLinux;
+    cursesSupport = true;
+    saneSupport = stdenv.hostPlatform.isLinux;
+    pulseaudioSupport = config.pulseaudio or stdenv.hostPlatform.isLinux;
+    udevSupport = stdenv.hostPlatform.isLinux;
+    xineramaSupport = stdenv.hostPlatform.isLinux;
+    sdlSupport = true;
+    mingwSupport = true;
+    usbSupport = true;
+    waylandSupport = stdenv.hostPlatform.isLinux;
+    x11Support = stdenv.hostPlatform.isLinux;
+    ffmpegSupport = true;
+  };
+
+  fullFlags = baseFlags // {
+    gtkSupport = stdenv.hostPlatform.isLinux;
+    gstreamerSupport = true;
+    openclSupport = true;
+    odbcSupport = true;
+    netapiSupport = stdenv.hostPlatform.isLinux;
+    vaSupport = stdenv.hostPlatform.isLinux;
+    pcapSupport = true;
+    v4lSupport = stdenv.hostPlatform.isLinux;
+    gphoto2Support = true;
+    krb5Support = true;
+    embedInstallers = true;
+  };
+
+in
+
 lib.makeExtensible (
   self:
   let
     callPackage = newScope self;
-  in
-  {
-    inherit callPackage wineBuild;
 
-    fonts = callPackage ../applications/emulators/wine/fonts.nix { };
-    minimal = callPackage ../applications/emulators/wine {
-      wineRelease = config.wine.release or "stable";
-      inherit wineBuild;
+    # Map user-facing release names to sources, pname suffix, and staging flag
+    releaseInfo = {
+      stable = {
+        src = sources.stable;
+        useStaging = false;
+      };
+      unstable = {
+        src = sources.unstable;
+        useStaging = false;
+      };
+      # Many versions have a "staging" variant, but when we say "staging",
+      # the version we want to use is "unstable".
+      staging = {
+        src = sources.unstable;
+        pnameSuffix = "-staging";
+        useStaging = true;
+      };
+      # "yabridge" enables staging too --- we are not interested in
+      # yabridge without the staging patches applied.
+      yabridge = {
+        src = sources.yabridge;
+        pnameSuffix = "-yabridge";
+        useStaging = true;
+      };
+      wayland = {
+        src = sources.stable;
+        useStaging = false;
+        x11Support = false;
+      };
     };
 
-    base = self.minimal.override {
-      gettextSupport = true;
-      fontconfigSupport = stdenv.hostPlatform.isLinux;
-      alsaSupport = stdenv.hostPlatform.isLinux;
-      openglSupport = true;
-      vulkanSupport = true;
-      tlsSupport = true;
-      cupsSupport = true;
-      dbusSupport = stdenv.hostPlatform.isLinux;
-      cairoSupport = stdenv.hostPlatform.isLinux;
-      cursesSupport = true;
-      saneSupport = stdenv.hostPlatform.isLinux;
-      pulseaudioSupport = config.pulseaudio or stdenv.hostPlatform.isLinux;
-      udevSupport = stdenv.hostPlatform.isLinux;
-      xineramaSupport = stdenv.hostPlatform.isLinux;
-      sdlSupport = true;
-      mingwSupport = true;
-      usbSupport = true;
-      waylandSupport = stdenv.hostPlatform.isLinux;
-      x11Support = stdenv.hostPlatform.isLinux;
-      ffmpegSupport = true;
-    };
+    defaultRelease = config.wine.release or "stable";
 
-    full = self.base.override {
-      gtkSupport = stdenv.hostPlatform.isLinux;
-      gstreamerSupport = true;
-      openclSupport = true;
-      odbcSupport = true;
-      netapiSupport = stdenv.hostPlatform.isLinux;
-      vaSupport = stdenv.hostPlatform.isLinux;
-      pcapSupport = true;
-      v4lSupport = stdenv.hostPlatform.isLinux;
-      gphoto2Support = true;
-      krb5Support = true;
-      embedInstallers = true;
-    };
+    mkWine =
+      flags: info: (callPackage ../applications/emulators/wine/packages.nix (flags // info)).${wineBuild};
 
-    stable = self.base.override { wineRelease = "stable"; };
-    stableFull = self.full.override { wineRelease = "stable"; };
+    mkVariants = flags: lib.mapAttrs (_: mkWine flags) (removeAttrs releaseInfo [ "yabridge" ]);
 
-    unstable = self.base.override { wineRelease = "unstable"; };
-    unstableFull = self.full.override { wineRelease = "unstable"; };
+    bases = mkVariants baseFlags;
+    fulls = mkVariants fullFlags;
 
-    staging = self.base.override { wineRelease = "staging"; };
-    stagingFull = self.full.override { wineRelease = "staging"; };
+  in
+  bases
+  // lib.mapAttrs' (name: pkg: lib.nameValuePair "${name}Full" pkg) fulls
+  // {
+    inherit callPackage wineBuild;
 
-    wayland = self.base.override {
-      x11Support = false;
-    };
-    waylandFull = self.full.override {
-      x11Support = false;
-    };
+    fonts = callPackage ../applications/emulators/wine/fonts.nix { };
+
+    minimal = mkWine { } releaseInfo.${defaultRelease};
+    base = bases.${defaultRelease};
+    full = fulls.${defaultRelease};
 
     yabridge =
       let
-        yabridge = self.base.override { wineRelease = "yabridge"; };
+        yabridge = (mkWine baseFlags releaseInfo.yabridge).overrideAttrs (old: {
+          env = old.env // {
+            NIX_CFLAGS_COMPILE = "-std=gnu17";
+          };
+        });
       in
       if wineBuild == "wineWow" then yabridge else lib.dontDistribute yabridge;
   }
