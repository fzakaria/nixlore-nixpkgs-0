From: "Vera Gonzalez" <me@vera.lgbt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/davinci-resolve: add QT_QPA_PLATFORM fallback on wayland
Date: Mon, 05 Oct 2026 16:13:58 +0000
Message-ID: <570562.patch.b74d61d7f66d@nixpkgs.nixlore.dev>
In-Reply-To: <570562@nixpkgs.nixlore.dev>
References: <570562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570562/commits/b74d61d7f66dae0ca6826b8750dfad7ca5764c7c
X-GitHub-Login: recursivepaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci-resolve/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 597c9de405b9..255eb5f3860d 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -351,7 +351,12 @@ buildFHSEnv {
     ''--bind "$HOME"/.local/share/DaVinciResolve/Extras ${davinci}/Extras''
   ];
 
+  # Resolve bundles Qt without a wayland platform plugin; fallback to `xcb`
+  # INFO: https://github.com/NixOS/nixpkgs/issues/341634
   runScript = "${bash}/bin/bash ${writeText "davinci-wrapper" ''
+    case "$QT_QPA_PLATFORM" in
+      wayland | wayland-egl) export QT_QPA_PLATFORM=xcb ;;
+    esac
     export QT_XKB_CONFIG_ROOT="${xkeyboard_config}/share/X11/xkb"
     export QT_PLUGIN_PATH="${davinci}/libs/plugins:$QT_PLUGIN_PATH"
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${davinci}/libs
