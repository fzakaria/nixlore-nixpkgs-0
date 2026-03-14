From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatbox: enable native Wayland support
Date: Sat, 14 Mar 2026 14:35:32 +0000
Message-ID: <499835.patch.a9fc828beb7a@nixpkgs.nixlore.dev>
In-Reply-To: <499835@nixpkgs.nixlore.dev>
References: <499835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499835/commits/a9fc828beb7ae827506c0f2ee574015ceb2d873f
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatbox/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ch/chatbox/package.nix b/pkgs/by-name/ch/chatbox/package.nix
index f9b26d324c1a..ea4c4a15d3e7 100644
--- a/pkgs/by-name/ch/chatbox/package.nix
+++ b/pkgs/by-name/ch/chatbox/package.nix
@@ -14,10 +14,22 @@ let
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
+
+  # Custom runScript to enable native Wayland support
+  runScript = writeScript "chatbox-run" ''
+    #!/bin/sh
+    if [ "''${NIXOS_OZONE_WL:-}" = "1" ] && [ -n "''${WAYLAND_DISPLAY:-}" ]; then
+      exec appimage-exec.sh -w ${appimageContents} -- --enable-features=UseOzonePlatform,WaylandWindowDecorations --ozone-platform-hint=wayland "$@"
+    else
+      exec appimage-exec.sh -w ${appimageContents} -- "$@"
+    fi
+  '';
 in
 appimageTools.wrapType2 {
   inherit pname version src;
 
+  runScript = runScript;
+
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/xyz.chatboxapp.app.desktop $out/share/applications/chatbox.desktop
     install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/xyz.chatboxapp.app.png $out/share/icons/hicolor/512x512/apps/chatbox.png
