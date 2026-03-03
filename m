From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cisco-packet-tracer_9: add mime files
Date: Tue, 03 Mar 2026 11:22:10 +0000
Message-ID: <496181.patch.bba8b3a2a9bd@nixpkgs.nixlore.dev>
In-Reply-To: <496181@nixpkgs.nixlore.dev>
References: <496181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496181/commits/bba8b3a2a9bdb1f7407986047ef3ce3f75df1be8
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the system not recognizing file types like .pkt and not
opening them with packet tracer.
---
 pkgs/by-name/ci/cisco-packet-tracer_9/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
index 4dba6142cfc4..cb146023df08 100644
--- a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
+++ b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
@@ -75,6 +75,8 @@ appimageTools.wrapType2 rec {
       install -Dm444 ${contents}/usr/share/icons/hicolor/48x48/apps/app.png $out/share/icons/hicolor/48x48/apps/cisco-packet-tracer-9.png
       cp -r ${contents}/usr/share/icons/gnome/48x48/mimetypes $out/share/icons/hicolor/48x48/
 
+      cp -r ${contents}/usr/share/mime $out/share/
+
       for desktop in $out/share/applications/*.desktop; do
         sed -i '/^\[Desktop Entry\]/a StartupWMClass=PacketTracer' "$desktop"
       done
