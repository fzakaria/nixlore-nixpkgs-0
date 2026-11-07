From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave, brave-origin: fix Qt plugin path lookup
Date: Sat, 07 Nov 2026 18:21:50 +0000
Message-ID: <584626.patch.4fb595bd4453@nixpkgs.nixlore.dev>
In-Reply-To: <584626@nixpkgs.nixlore.dev>
References: <584626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584626/commits/4fb595bd4453b5924e7cf2ec6b0767fbbcaba8a7
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On KDE, Brave's Qt shim starts a QApplication for theming. The wrapper
did not set QT_PLUGIN_PATH, so Qt could load Wayland shell-integration
plugins from the session's Qt installation instead of the Qt version
Brave was built against. With mismatched Qt versions (e.g. Plasma from
26.05 on Qt 6.11 and Brave from unstable on Qt 6.12), those plugins fail
with an undefined symbol and Qt aborts.

Always prepend Brave's own qtbase plugins, which include the
wayland-shell-integration plugin Brave needs. Brave already depends on
qt6.qtbase, so this adds nothing to the default closure.

Add a plasmaSupport option, disabled by default, that bundles the Plasma
platform theme and Breeze style plugins so the "Use QT" appearance
follows Plasma even when the session uses a different Qt version. The
KDE libraries need the libstdc++ they were built with, so the option
also adds stdenv.cc.cc.lib to the library path.

Fixes the crash reported in #578982.

(cherry picked from commit 32eda05cc9f648c43705d4bbc9e24ece2d1c1f8a)
---
 .../networking/browsers/brave/make-brave.nix  | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index 52ecbb404f1d..ef8da7f53157 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -42,6 +42,7 @@
   gtk3,
   gtk4,
   qt6,
+  kdePackages,
   libx11,
   libxscrnsaver,
   libxcomposite,
@@ -90,6 +91,9 @@
   # For Vulkan support (--enable-features=Vulkan); disabled by default as it seems to break VA-API
   vulkanSupport ? false,
   enableVulkan ? vulkanSupport,
+  # Add KDE Plasma/Breeze Qt plugins for theming. Disabled by default to
+  # avoid pulling KDE dependencies into the default Brave closure.
+  plasmaSupport ? false,
 }:
 
 let
@@ -164,6 +168,13 @@ let
     vulkan-loader # Chromium and Dawn dlopen libvulkan.so.1 by name.
     qt6.qtbase
   ]
+  ++ optionals plasmaSupport [
+    # KDE libraries need the libstdc++ they were built with, ahead of any
+    # older copy that the session's graphics driver may load first.
+    stdenv.cc.cc.lib
+    kdePackages.plasma-integration
+    kdePackages.breeze
+  ]
   ++ optional pulseSupport libpulseaudio
   ++ optional libvaSupport libva;
 
@@ -303,6 +314,15 @@ stdenv.mkDerivation {
         ]
       }
       --set CHROME_WRAPPER ${pname}
+      # Always put Brave's own qtbase plugins first; a session with a different
+      # Qt version could otherwise make Qt load incompatible platform or
+      # shell-integration plugins and abort. The Plasma/Breeze plugins sit
+      # behind plasmaSupport to avoid pulling KDE into the default closure.
+      --prefix QT_PLUGIN_PATH : ${qt6.qtbase}/lib/qt-6/plugins
+      ${optionalString plasmaSupport ''
+        --prefix QT_PLUGIN_PATH : ${kdePackages.plasma-integration}/lib/qt-6/plugins
+        --prefix QT_PLUGIN_PATH : ${kdePackages.breeze}/lib/qt-6/plugins
+      ''}
       ${optionalString (enableFeatures != [ ]) ''
         --add-flags "--enable-features=${strings.concatStringsSep "," enableFeatures}\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+,WaylandWindowDecorations --enable-wayland-ime=true}}"
       ''}
