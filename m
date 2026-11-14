From: "ipoupaille" <36363815+ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playonlinux: install missing desktop icons
Date: Sat, 14 Nov 2026 20:06:02 +0000
Message-ID: <588324.patch.4f4640833858@nixpkgs.nixlore.dev>
In-Reply-To: <588324@nixpkgs.nixlore.dev>
References: <588324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588324/commits/4f4640833858486e1636a2af39a3057e68c93c5c
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playonlinux/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pl/playonlinux/package.nix b/pkgs/by-name/pl/playonlinux/package.nix
index 442843f63e85..df4f531c8abc 100644
--- a/pkgs/by-name/pl/playonlinux/package.nix
+++ b/pkgs/by-name/pl/playonlinux/package.nix
@@ -125,6 +125,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -D -m644 etc/PlayOnLinux.desktop $out/share/applications/playonlinux.desktop
 
+    for size in 16 22 32; do
+      install -D -m644 etc/playonlinux''${size}.png $out/share/icons/hicolor/''${size}x''${size}/apps/playonlinux.png
+    done
+    install -D -m644 etc/playonlinux.png $out/share/icons/hicolor/128x128/apps/playonlinux.png
+
     makeWrapper $out/share/playonlinux/playonlinux{,-wrapper} \
       --prefix PATH : ${binpath} \
       --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/GConf
