From: "Jinhua Xu" <jinhua.xu@zju.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: fix rendering with non-C numeric locales
Date: Wed, 08 Jul 2026 03:46:41 +0000
Message-ID: <539457.patch.304ccc71ef04@nixpkgs.nixlore.dev>
In-Reply-To: <539457@nixpkgs.nixlore.dev>
References: <539457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539457/commits/304ccc71ef04304f9fce698501c25946bea699f5
X-GitHub-Login: Xu-jinhua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set LC_NUMERIC=C for the Linux wrapper to avoid rendering issues with decimal-comma locales.

Co-authored-by: shmul95 <146193617+shmul95@users.noreply.github.com>
---
 pkgs/by-name/we/wechat/linux.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
index 0cd55930e051..33453e1c5482 100644
--- a/pkgs/by-name/we/wechat/linux.nix
+++ b/pkgs/by-name/we/wechat/linux.nix
@@ -170,6 +170,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   preFixup = ''
     mkdir -p "$out/bin"
 
+    # Force LC_NUMERIC=C so WeChat's bundled Skia SVG parser (strtod) works under decimal-comma locales.
     makeShellWrapper "$out/opt/wechat/wechat" "$out/bin/wechat" \
       "''${gappsWrapperArgs[@]}" \
       --suffix PATH : "${
@@ -185,6 +186,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --set XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb" \
       --set XLOCALEDIR "${libx11}/share/X11/locale" \
       --set-default QT_AUTO_SCREEN_SCALE_FACTOR 1 \
+      --set LC_NUMERIC C \
       --run '
         if [ -z "''${QT_QPA_PLATFORM:-}" ]; then
           if [ -n "''${WAYLAND_DISPLAY:-}" ] || [ "''${XDG_SESSION_TYPE:-}" = wayland ]; then
