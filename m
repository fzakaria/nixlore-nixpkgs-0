From: "bahrom04" <magdiyevbahrom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cisco-packet-tracer_9: fix launch app icon
Date: Sat, 21 Feb 2026 07:53:05 +0000
Message-ID: <492691.patch.3ea105e4a193@nixpkgs.nixlore.dev>
In-Reply-To: <492691@nixpkgs.nixlore.dev>
References: <492691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492691/commits/3ea105e4a193108dae74f1d15e693ecaa61264cb
X-GitHub-Login: bahrom04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cisco-packet-tracer_9/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
index 8fc360fef57a..4dba6142cfc4 100644
--- a/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
+++ b/pkgs/by-name/ci/cisco-packet-tracer_9/package.nix
@@ -74,6 +74,10 @@ appimageTools.wrapType2 rec {
 
       install -Dm444 ${contents}/usr/share/icons/hicolor/48x48/apps/app.png $out/share/icons/hicolor/48x48/apps/cisco-packet-tracer-9.png
       cp -r ${contents}/usr/share/icons/gnome/48x48/mimetypes $out/share/icons/hicolor/48x48/
+
+      for desktop in $out/share/applications/*.desktop; do
+        sed -i '/^\[Desktop Entry\]/a StartupWMClass=PacketTracer' "$desktop"
+      done
     '';
 
   meta = {
