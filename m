From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: fix launch handling
Date: Mon, 16 Nov 2026 23:34:17 +0000
Message-ID: <589234.patch.6ac0217ce02f@nixpkgs.nixlore.dev>
In-Reply-To: <589234@nixpkgs.nixlore.dev>
References: <589234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589234/commits/6ac0217ce02f9bfe6bc339556612d6cbbcd55695
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium requires its libexec binary to be named "chrome", otherwise it
doesn't consider the "other" process relevant for locking and a few
other things [1]. Rename just the libexec binary, leaving the wrapped
launcher name intact, this is sufficient for its own checks.

Also add a tmpfiles rule to preserve the singleton sockets Chromium
creates. This will obviously only work on NixOS and only with enable =
true, but any other solution would require significant Chromium changes.

These two fixes fix the issue that after a switch any new Chromium start
ends up with two Chromiums "sharing" their user data dir, breaking
things. Now the "new" Chromium can reliably launch the URL in the old
one and if that fails the lock for the user data dir actually holds up.

[1] https://source.chromium.org/chromium/chromium/src/+/main:chrome/common/chrome_constants.cc;l=49
---
 nixos/modules/programs/chromium.nix                        | 7 +++++++
 pkgs/applications/networking/browsers/chromium/browser.nix | 2 +-
 pkgs/applications/networking/browsers/chromium/common.nix  | 2 +-
 pkgs/applications/networking/browsers/chromium/default.nix | 2 +-
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 2d2aefd421ce..265dfec31fe9 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -198,5 +198,12 @@ in
         text = builtins.toJSON cfg.extraOptsRecommended;
       };
     };
+
+    # Keep Chromium singleton around, it's needed to be able to reliably
+    # open new pages in existing instances, especially after switches.
+    systemd.tmpfiles.rules = lib.mkIf cfg.enable [
+      "x /tmp/org.chromium.Chromium.??????"
+      "x /tmp/com.google.Chrome.??????"
+    ];
   };
 }
diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 269f858ef235..7d2219c500ae 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -29,7 +29,7 @@ mkChromiumDerivation (base: rec {
     cp -v "$buildPath/icudtl.dat" "$libExecPath/"
     cp -vLR "$buildPath/locales" "$buildPath/resources" "$libExecPath/"
     cp -v "$buildPath/chrome_crashpad_handler" "$libExecPath/"
-    cp -v "$buildPath/chrome" "$libExecPath/$packageName"
+    cp -v "$buildPath/chrome" "$libExecPath/chrome"
 
     # Swiftshader
     # See https://stackoverflow.com/a/4264351/263061 for the find invocation.
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index e03bcdbc1cea..9e0ce46cc97e 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -1351,7 +1351,7 @@ let
     postFixup = ''
       # Make sure that libGLESv2 and libvulkan are found by dlopen in both chromium binary and ANGLE libGLESv2.so.
       # libpci (from pciutils) is needed by dlopen in angle/src/gpu_info_util/SystemInfo_libpci.cpp
-      for chromiumBinary in "$libExecPath/$packageName" "$libExecPath/libGLESv2.so"; do
+      for chromiumBinary in "$libExecPath/${if packageName == "chromium" then "chrome" else packageName}" "$libExecPath/libGLESv2.so"; do
         patchelf --set-rpath "${
           lib.makeLibraryPath [
             libGL
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 3880f928ca51..cd2717649838 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -124,7 +124,7 @@ stdenv.mkDerivation {
 
   buildCommand =
     let
-      browserBinary = "${chromiumWV}/libexec/chromium/chromium";
+      browserBinary = "${chromiumWV}/libexec/chromium/chrome";
       libPath = lib.makeLibraryPath [
         libva
         pipewire
