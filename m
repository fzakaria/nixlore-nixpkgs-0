From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gnuradio: Allow overriding .pkgs with packageOverrides
Date: Thu, 14 Aug 2025 20:46:05 +0000
Message-ID: <433777.patch.c36fb059a65b@nixpkgs.nixlore.dev>
In-Reply-To: <433777@nixpkgs.nixlore.dev>
References: <433777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433777/commits/c36fb059a65b07c226761df24c26161c4ef17584
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with the following diff:

```diff
diff --git i/pkgs/by-name/gq/gqrx/package.nix w/pkgs/by-name/gq/gqrx/package.nix
index 1d91b52ce7a8..111eb293ac9b 100644
--- i/pkgs/by-name/gq/gqrx/package.nix
+++ w/pkgs/by-name/gq/gqrx/package.nix
@@ -27,7 +27,19 @@ assert portaudioSupport -> portaudio != null;
 # audio backends are mutually exclusive
 assert !(pulseaudioSupport && portaudioSupport);

-gnuradioMinimal.pkgs.mkDerivation rec {
+let
+  gnuradioMinimal' = gnuradioMinimal.override {
+    packageOverrides = grSelf: grSuper: {
+      osmosdr = grSuper.osmosdr.override {
+        airspy = null;
+        hackrf = null;
+        libbladeRF = null;
+        soapysdr-with-plugins = null;
+      };
+    };
+  };
+in
+gnuradioMinimal'.pkgs.mkDerivation rec {
   pname = "gqrx";
   version = "2.17.7";

@@ -47,14 +59,14 @@ gnuradioMinimal.pkgs.mkDerivation rec {
   ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;

   buildInputs = [
-    gnuradioMinimal.unwrapped.logLib
+    gnuradioMinimal'.unwrapped.logLib
     mpir
     fftwFloat
     libjack2
-    gnuradioMinimal.unwrapped.boost
+    gnuradioMinimal'.unwrapped.boost
     qt6Packages.qtbase
     qt6Packages.qtsvg
-    gnuradioMinimal.pkgs.osmosdr
+    gnuradioMinimal'.pkgs.osmosdr
     rtl-sdr
     hackrf
   ]
@@ -62,9 +74,9 @@ gnuradioMinimal.pkgs.mkDerivation rec {
     alsa-lib
     qt6Packages.qtwayland
   ]
-  ++ lib.optionals (gnuradioMinimal.hasFeature "gr-ctrlport") [
+  ++ lib.optionals (gnuradioMinimal'.hasFeature "gr-ctrlport") [
     thrift
-    gnuradioMinimal.unwrapped.python.pkgs.thrift
+    gnuradioMinimal'.unwrapped.python.pkgs.thrift
   ]
   ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
   ++ lib.optionals portaudioSupport [ portaudio ];
```
---
 doc/release-notes/rl-2605.section.md         | 16 ++++++++++++++
 pkgs/applications/radio/gnuradio/wrapper.nix |  8 ++++++-
 pkgs/by-name/gn/gnuradioMinimal/package.nix  |  2 ++
 pkgs/top-level/gnuradio-packages.nix         | 23 ++++++++++----------
 4 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index bac690a7cbe4..dd8a7bfd701f 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -240,6 +240,22 @@
 
 - We now use the upstream wrapper script for Gradle, supporting both the `JAVA_HOME` and `GRADLE_OPTS` environment variables.
 
+- `gnuradio`: Overriding the `.pkgs` package set is now possible with a `packageOverrides` function, like with `python.pkgs` and other language-specific package sets.
+Example:
+
+```nix
+gnuradioMinimal.override {
+  packageOverrides = grSelf: grSuper: {
+    osmosdr = grSuper.osmosdr.override {
+      airspy = null;
+      hackrf = null;
+      libbladeRF = null;
+      soapysdr-with-plugins = null;
+    };
+  };
+}
+```
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index d555d23e2fc4..4afa3cca6afc 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -56,6 +56,7 @@
   ],
   # Allow to add whatever you want to the wrapper
   extraMakeWrapperArgs ? [ ],
+  packageOverrides ? (self: super: { }),
 }:
 
 let
@@ -191,7 +192,12 @@ let
   );
 
   packages = import ../../../top-level/gnuradio-packages.nix {
-    inherit lib stdenv newScope;
+    inherit
+      lib
+      stdenv
+      newScope
+      packageOverrides
+      ;
     gnuradio = unwrapped;
   };
   passthru = unwrapped.passthru // {
diff --git a/pkgs/by-name/gn/gnuradioMinimal/package.nix b/pkgs/by-name/gn/gnuradioMinimal/package.nix
index f0e3c01b1e55..8dd2039cbe3e 100644
--- a/pkgs/by-name/gn/gnuradioMinimal/package.nix
+++ b/pkgs/by-name/gn/gnuradioMinimal/package.nix
@@ -2,11 +2,13 @@
   gnuradio,
   volk,
   uhdMinimal,
+  packageOverrides ? (self: super: { }),
 }:
 # A build without gui components and other utilities not needed for end user
 # libraries
 gnuradio.override {
   doWrap = false;
+  inherit packageOverrides;
   unwrapped = gnuradio.unwrapped.override {
     volk = volk.override {
       # So it will not reference python
diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
index ab5d648064aa..a9857f193aca 100644
--- a/pkgs/top-level/gnuradio-packages.nix
+++ b/pkgs/top-level/gnuradio-packages.nix
@@ -3,6 +3,7 @@
   stdenv,
   newScope,
   gnuradio, # unwrapped gnuradio
+  packageOverrides,
 }:
 
 lib.makeScope newScope (
@@ -34,21 +35,21 @@ lib.makeScope newScope (
         inherit (gnuradio) uhd;
       }
     );
-  in
-  {
-
-    inherit callPackage mkDerivation mkDerivationWith;
 
-    ### Packages
+    # Base package set without overrides
+    basePackages = {
+      inherit callPackage mkDerivation mkDerivationWith;
 
-    bladeRF = callPackage ../development/gnuradio-modules/bladeRF/default.nix { };
+      bladeRF = callPackage ../development/gnuradio-modules/bladeRF/default.nix { };
 
-    lora_sdr = callPackage ../development/gnuradio-modules/lora_sdr/default.nix { };
+      lora_sdr = callPackage ../development/gnuradio-modules/lora_sdr/default.nix { };
 
-    osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix { };
+      osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix { };
 
-    fosphor = callPackage ../development/gnuradio-modules/fosphor/default.nix { };
+      fosphor = callPackage ../development/gnuradio-modules/fosphor/default.nix { };
 
-    gr-difi = callPackage ../development/gnuradio-modules/gr-difi/default.nix { };
-  }
+      gr-difi = callPackage ../development/gnuradio-modules/gr-difi/default.nix { };
+    };
+  in
+  basePackages // (packageOverrides self basePackages)
 )
