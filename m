From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kdePackages: refactor to extend qt6Packages properly
Date: Thu, 18 Jun 2026 18:54:34 +0000
Message-ID: <533069.patch.8764233ac5d9@nixpkgs.nixlore.dev>
In-Reply-To: <533069@nixpkgs.nixlore.dev>
References: <533069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533069/commits/8764233ac5d9e9213be29568990afe2d4d46137c
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix            | 159 +++++++++++++++-----------------
 pkgs/kde/frameworks/default.nix |   5 +-
 pkgs/kde/gear/default.nix       |   5 +-
 pkgs/kde/plasma/default.nix     |   5 +-
 4 files changed, 88 insertions(+), 86 deletions(-)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 5ee3785b7eb5..17ae9805ce7b 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -1,105 +1,98 @@
 {
   lib,
-  generateSplicesForMkScope,
-  makeScopeWithSplicing',
   fetchurl,
   qt6Packages,
   cmark,
-  gpgme,
   taglib,
   wayland-protocols,
   wayland,
   zxing-cpp,
 }:
+
 let
-  allPackages =
-    self:
-    let
-      frameworks = import ./frameworks { inherit (self) callPackage; };
-      gear = import ./gear { inherit (self) callPackage; };
-      plasma = import ./plasma { inherit (self) callPackage; };
+  sets = [
+    "gear"
+    "frameworks"
+    "plasma"
+  ];
 
-      sets = [
-        "gear"
-        "frameworks"
-        "plasma"
-      ];
+  frameworks = import ./frameworks;
+  gear = import ./gear;
+  plasma = import ./plasma;
 
-      loadUrls = set: lib.importJSON (./generated/sources + "/${set}.json");
-      allUrls = lib.attrsets.mergeAttrsList (map loadUrls sets);
+  loadUrls = set: lib.importJSON (./generated/sources + "/${set}.json");
+  allUrls = lib.attrsets.mergeAttrsList (map loadUrls sets);
 
-      sources = lib.mapAttrs (
-        _: v:
-        (fetchurl {
-          inherit (v) url hash;
-        })
-        // {
-          inherit (v) version;
-        }
-      ) allUrls;
-    in
-    (
-      qt6Packages
-      // frameworks
-      // gear
-      // plasma
+  allPackages = final: prev: {
+    sources = lib.mapAttrs (
+      _: v:
+      (fetchurl {
+        inherit (v) url hash;
+      })
       // {
-        # Aliases to simplify test-building entire package sets
-        inherit
-          sources
-          frameworks
-          gear
-          plasma
-          ;
+        inherit (v) version;
+      }
+    ) allUrls;
 
-        mkKdeDerivation = self.callPackage (import ./lib/mk-kde-derivation.nix self) { };
+    # Aliases to simplify test-building entire package sets
+    inherit (final)
+      frameworks
+      gear
+      plasma
+      ;
 
-        # THIRD PARTY
-        inherit
-          cmark
-          taglib
-          wayland
-          wayland-protocols
-          zxing-cpp
-          ;
+    mkKdeDerivation = final.callPackage (import ./lib/mk-kde-derivation.nix final) { };
 
-        # Alias to match metadata
-        kquickimageeditor = self.kquickimageedit;
+    # THIRD PARTY
+    inherit
+      cmark
+      taglib
+      wayland
+      wayland-protocols
+      zxing-cpp
+      ;
 
-        selenium-webdriver-at-spi = null; # Used for integration tests that we don't run, stub
+    # Alias to match metadata
+    kquickimageeditor = final.kquickimageedit;
 
-        alpaka = self.callPackage ./misc/alpaka { };
-        glaxnimate = self.callPackage ./misc/glaxnimate { };
-        kdiagram = self.callPackage ./misc/kdiagram { };
-        kdevelop-pg-qt = self.callPackage ./misc/kdevelop-pg-qt { };
-        kdsoap-ws-discovery-client = self.callPackage ./misc/kdsoap-ws-discovery-client { };
-        kirigami-addons = self.callPackage ./misc/kirigami-addons { };
-        kio-extras-kf5 = self.callPackage ./misc/kio-extras-kf5 { };
-        kio-fuse = self.callPackage ./misc/kio-fuse { };
-        klevernotes = self.callPackage ./misc/klevernotes { };
-        ktextaddons = self.callPackage ./misc/ktextaddons { };
-        kup = self.callPackage ./misc/kup { };
-        marknote = self.callPackage ./misc/marknote { };
-        mpvqt = self.callPackage ./misc/mpvqt { };
-        oxygen-icons = self.callPackage ./misc/oxygen-icons { };
-        phonon = self.callPackage ./misc/phonon { };
-        phonon-vlc = self.callPackage ./misc/phonon-vlc { };
-        plasma-pass = self.callPackage ./misc/plasma-pass { };
-        plasma-wayland-protocols = self.callPackage ./misc/plasma-wayland-protocols { };
-        polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 { };
-        pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt { };
+    selenium-webdriver-at-spi = null; # Used for integration tests that we don't run, stub
 
-        applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
-        dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
-        karousel = self.callPackage ./third-party/karousel { };
-        koi = self.callPackage ./third-party/koi { };
-        krohnkite = self.callPackage ./third-party/krohnkite { };
-        kzones = self.callPackage ./third-party/kzones { };
-        wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
-      }
-    );
+    alpaka = final.callPackage ./misc/alpaka { };
+    glaxnimate = final.callPackage ./misc/glaxnimate { };
+    kdiagram = final.callPackage ./misc/kdiagram { };
+    kdevelop-pg-qt = final.callPackage ./misc/kdevelop-pg-qt { };
+    kdsoap-ws-discovery-client = final.callPackage ./misc/kdsoap-ws-discovery-client { };
+    kirigami-addons = final.callPackage ./misc/kirigami-addons { };
+    kio-extras-kf5 = final.callPackage ./misc/kio-extras-kf5 { };
+    kio-fuse = final.callPackage ./misc/kio-fuse { };
+    klevernotes = final.callPackage ./misc/klevernotes { };
+    ktextaddons = final.callPackage ./misc/ktextaddons { };
+    kup = final.callPackage ./misc/kup { };
+    marknote = final.callPackage ./misc/marknote { };
+    mpvqt = final.callPackage ./misc/mpvqt { };
+    oxygen-icons = final.callPackage ./misc/oxygen-icons { };
+    phonon = final.callPackage ./misc/phonon { };
+    phonon-vlc = final.callPackage ./misc/phonon-vlc { };
+    plasma-pass = final.callPackage ./misc/plasma-pass { };
+    plasma-wayland-protocols = final.callPackage ./misc/plasma-wayland-protocols { };
+    polkit-qt-1 = final.callPackage ./misc/polkit-qt-1 { };
+    pulseaudio-qt = final.callPackage ./misc/pulseaudio-qt { };
+
+    applet-window-buttons6 = final.callPackage ./third-party/applet-window-buttons6 { };
+    dynamic-workspaces = final.callPackage ./third-party/dynamic-workspaces { };
+    karousel = final.callPackage ./third-party/karousel { };
+    koi = final.callPackage ./third-party/koi { };
+    krohnkite = final.callPackage ./third-party/krohnkite { };
+    kzones = final.callPackage ./third-party/kzones { };
+    wallpaper-engine-plugin = final.callPackage ./third-party/wallpaper-engine-plugin { };
+  };
 in
-makeScopeWithSplicing' {
-  otherSplices = generateSplicesForMkScope "kdePackages";
-  f = allPackages;
-}
+
+qt6Packages.overrideScope (
+  lib.fixedPoints.composeManyExtensions [
+    frameworks
+    gear
+    plasma
+    allPackages
+  ]
+)
diff --git a/pkgs/kde/frameworks/default.nix b/pkgs/kde/frameworks/default.nix
index 148c6a3d9895..75f5542d40a2 100644
--- a/pkgs/kde/frameworks/default.nix
+++ b/pkgs/kde/frameworks/default.nix
@@ -1,4 +1,7 @@
-{ callPackage }:
+final: prev:
+let
+  inherit (final) callPackage;
+in
 {
   attica = callPackage ./attica { };
   baloo = callPackage ./baloo { };
diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index 9299ba2eb66e..1e1d3e0be37a 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -1,4 +1,7 @@
-{ callPackage }:
+final: prev:
+let
+  inherit (final) callPackage;
+in
 {
   accessibility-inspector = callPackage ./accessibility-inspector { };
   akonadi = callPackage ./akonadi { };
diff --git a/pkgs/kde/plasma/default.nix b/pkgs/kde/plasma/default.nix
index 18a9a67a9162..f37d0af4ad18 100644
--- a/pkgs/kde/plasma/default.nix
+++ b/pkgs/kde/plasma/default.nix
@@ -1,4 +1,7 @@
-{ callPackage }:
+final: prev:
+let
+  inherit (final) callPackage;
+in
 {
   aurorae = callPackage ./aurorae { };
   bluedevil = callPackage ./bluedevil { };
