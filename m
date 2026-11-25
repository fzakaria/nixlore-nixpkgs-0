From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: fix Qt IM module handling in Linux wrapper
Date: Wed, 25 Nov 2026 09:27:42 +0000
Message-ID: <592954.patch.1e8e36db8200@nixpkgs.nixlore.dev>
In-Reply-To: <592954@nixpkgs.nixlore.dev>
References: <592954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592954/commits/1e8e36db8200b9e6e075719fbc9323d4c7823a59
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-by: definfo <comonad@a-stable.com>
---
 pkgs/by-name/we/wechat/linux.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
index c7f0bebb172a..0cd55930e051 100644
--- a/pkgs/by-name/we/wechat/linux.nix
+++ b/pkgs/by-name/we/wechat/linux.nix
@@ -189,23 +189,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         if [ -z "''${QT_QPA_PLATFORM:-}" ]; then
           if [ -n "''${WAYLAND_DISPLAY:-}" ] || [ "''${XDG_SESSION_TYPE:-}" = wayland ]; then
             export QT_QPA_PLATFORM=wayland
-            export QT_IM_MODULE=text-input-unstable-v3
           else
             export QT_QPA_PLATFORM=xcb
+          fi
+        fi
 
+        case "''${QT_QPA_PLATFORM}" in
+          wayland*)
+            export QT_IM_MODULE="''${QT_IM_MODULE:-text-input-unstable-v3}"
+            ;;
+          xcb*)
             case "''${XMODIFIERS:-}" in
               *@im=fcitx*)
-                export QT_IM_MODULE=fcitx
-                export GTK_IM_MODULE=fcitx
+                export QT_IM_MODULE="''${QT_IM_MODULE:-fcitx}"
+                export GTK_IM_MODULE="''${GTK_IM_MODULE:-fcitx}"
                 ;;
               *@im=ibus*)
-                export QT_IM_MODULE=ibus
-                export GTK_IM_MODULE=ibus
-                export IBUS_USE_PORTAL=1
+                export QT_IM_MODULE="''${QT_IM_MODULE:-ibus}"
+                export GTK_IM_MODULE="''${GTK_IM_MODULE:-ibus}"
+                export IBUS_USE_PORTAL="''${IBUS_USE_PORTAL:-1}"
                 ;;
             esac
-          fi
-        fi
+            ;;
+        esac
       '
   '';
 
