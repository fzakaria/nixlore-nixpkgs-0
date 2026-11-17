From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wechat: fix WeChatAppEx desktop/Wayland handling and runtime deps
Date: Tue, 17 Nov 2026 05:20:26 +0000
Message-ID: <589331.patch.d5c90be8c5d5@nixpkgs.nixlore.dev>
In-Reply-To: <589331@nixpkgs.nixlore.dev>
References: <589331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589331/commits/d5c90be8c5d5b5d7ad1bb16593a5ea753e5e22a0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (Gemini 4 Argon)
---
 pkgs/by-name/we/wechat/linux.nix   | 25 +++++++++++++++++--------
 pkgs/by-name/we/wechat/package.nix |  4 ++++
 2 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
index 856890a0a097..c7f0bebb172a 100644
--- a/pkgs/by-name/we/wechat/linux.nix
+++ b/pkgs/by-name/we/wechat/linux.nix
@@ -34,6 +34,7 @@
   libglvnd,
   libjack2,
   libpulseaudio,
+  libsecret,
   libxcb,
   libxcb-keysyms,
   libxkbcommon,
@@ -41,10 +42,13 @@
   nspr,
   nss,
   pango,
+  pciutils,
   pipewire,
   systemd,
   util-linuxMinimal,
   wayland,
+  which,
+  xdg-utils,
   xkeyboard-config,
   zlib,
 
@@ -135,7 +139,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     gtk3
     libglvnd
     libpulseaudio
+    libsecret
     libxcursor
+    pciutils
     pipewire
     systemd
     wayland
@@ -151,6 +157,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     substituteInPlace "$out/share/applications/wechat.desktop" \
       --replace-fail "/usr/bin/wechat" "wechat"
 
+    substituteInPlace "$out/share/applications/com.tencent.wechatappex.desktop" \
+      --replace-fail "/opt/wechat/RadiumWMPF/runtime/WeChatAppEx" "$out/opt/wechat/RadiumWMPF/runtime/WeChatAppEx"
+
     sed -i 's|^Icon=.*|Icon=wechat|' "$out/share/applications/wechat.desktop"
 
     runHook postInstall
@@ -163,6 +172,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     makeShellWrapper "$out/opt/wechat/wechat" "$out/bin/wechat" \
       "''${gappsWrapperArgs[@]}" \
+      --suffix PATH : "${
+        lib.makeBinPath [
+          dbus
+          glib
+          which
+          xdg-utils
+        ]
+      }" \
       --prefix LD_PRELOAD : "${lib.getLib libredirect}/lib/libredirect.so" \
       --prefix NIX_REDIRECTS : "/usr/bin/lsblk=${lib.getExe' util-linuxMinimal "lsblk"}" \
       --set XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb" \
@@ -203,14 +220,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       libffmpeg.so \
       "$out/opt/wechat/RadiumWMPF/runtime/libffmpeg.so" \
       "$out/opt/wechat/RadiumWMPF/runtime/WeChatAppEx"
-
-    wrapProgramShell "$out/opt/wechat/RadiumWMPF/runtime/WeChatAppEx" \
-      --run '
-        if [ -n "''${NIXOS_OZONE_WL:-}" ] && [ -n "''${WAYLAND_DISPLAY:-}" ]; then
-          export GDK_BACKEND=wayland
-          set -- --ozone-platform=wayland "$@"
-        fi
-      '
   '';
 
   passthru = passthru finalAttrs;
diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index d81d4d752572..75d843c4bdf6 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -36,6 +36,7 @@
   libglvnd,
   libjack2,
   libpulseaudio,
+  libsecret,
   libxcb,
   libxcb-keysyms,
   libxkbcommon,
@@ -43,10 +44,13 @@
   nspr,
   nss,
   pango,
+  pciutils,
   pipewire,
   systemd,
   util-linuxMinimal,
   wayland,
+  which,
+  xdg-utils,
   xkeyboard-config,
   zlib,
 }@args:
