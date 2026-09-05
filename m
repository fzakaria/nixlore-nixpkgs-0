From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wechat: support wayland on linux
Date: Sat, 05 Sep 2026 14:52:58 +0000
Message-ID: <560225.patch.ea41ebe3e788@nixpkgs.nixlore.dev>
In-Reply-To: <560225@nixpkgs.nixlore.dev>
References: <560225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560225/commits/ea41ebe3e788f3f374e04885f4f60aca20efefed
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-by: definfo <comonad@a-stable.com>
---
 pkgs/by-name/we/wechat/linux.nix   | 48 ++++++++++++++++++++----------
 pkgs/by-name/we/wechat/package.nix |  1 +
 2 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
index ed6a156c9296..5901879f0e12 100644
--- a/pkgs/by-name/we/wechat/linux.nix
+++ b/pkgs/by-name/we/wechat/linux.nix
@@ -53,7 +53,6 @@
   meta,
   ...
 }:
-
 stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname;
   inherit (finalAttrs.passthru.source) version;
@@ -160,26 +159,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontWrapGApps = true;
 
   preFixup = ''
-    # Bundled Qt 5 cannot position IME candidate popups under native Wayland.
+    mkdir -p "$out/bin"
+
     makeShellWrapper "$out/opt/wechat/wechat" "$out/bin/wechat" \
       "''${gappsWrapperArgs[@]}" \
-      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-      --set NIX_REDIRECTS "/usr/bin/lsblk=${lib.getExe' util-linuxMinimal "lsblk"}" \
+      --prefix LD_PRELOAD : "${lib.getLib libredirect}/lib/libredirect.so" \
+      --prefix NIX_REDIRECTS : "/usr/bin/lsblk=${lib.getExe' util-linuxMinimal "lsblk"}" \
       --set XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb" \
       --set XLOCALEDIR "${libx11}/share/X11/locale" \
-      --set QT_QPA_PLATFORM "xcb" \
-      --set-default QT_AUTO_SCREEN_SCALE_FACTOR "1" \
+      --set-default QT_AUTO_SCREEN_SCALE_FACTOR 1 \
       --run '
-        if [ -z "''${QT_IM_MODULE:-}" ]; then
-          case "''${XMODIFIERS:-}" in
-            *fcitx*)
-              export QT_IM_MODULE=fcitx
-              ;;
-            *ibus*)
-              export QT_IM_MODULE=ibus
-              export IBUS_USE_PORTAL=1
-              ;;
-          esac
+        if [ -z "''${QT_QPA_PLATFORM:-}" ]; then
+          if [ -n "''${WAYLAND_DISPLAY:-}" ] || [ "''${XDG_SESSION_TYPE:-}" = wayland ]; then
+            export QT_QPA_PLATFORM=wayland
+            export QT_IM_MODULE=text-input-unstable-v3
+          else
+            export QT_QPA_PLATFORM=xcb
+
+            case "''${XMODIFIERS:-}" in
+              *@im=fcitx*)
+                export QT_IM_MODULE=fcitx
+                export GTK_IM_MODULE=fcitx
+                ;;
+              *@im=ibus*)
+                export QT_IM_MODULE=ibus
+                export GTK_IM_MODULE=ibus
+                export IBUS_USE_PORTAL=1
+                ;;
+            esac
+          fi
         fi
       '
   '';
@@ -195,6 +203,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       libffmpeg.so \
       "$out/opt/wechat/RadiumWMPF/runtime/libffmpeg.so" \
       "$out/opt/wechat/RadiumWMPF/runtime/WeChatAppEx"
+
+    wrapProgramShell "$out/opt/wechat/RadiumWMPF/runtime/WeChatAppEx" \
+      --run '
+        if [ -n "''${NIXOS_OZONE_WL:-}" ] && [ -n "''${WAYLAND_DISPLAY:-}" ]; then
+          export GDK_BACKEND=wayland
+          set -- --ozone-platform=wayland "$@"
+        fi
+      '
   '';
 
   passthru = passthru finalAttrs;
diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index 287a8b356d53..fa849672f35f 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -16,6 +16,7 @@
   at-spi2-core,
   bzip2,
   cairo,
+  coreutils,
   cups,
   dbus,
   expat,
