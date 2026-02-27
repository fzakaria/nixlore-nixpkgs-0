From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rfdump: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 23:53:21 +0000
Message-ID: <495031.patch.c2698a212205@nixpkgs.nixlore.dev>
In-Reply-To: <495031@nixpkgs.nixlore.dev>
References: <495031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495031/commits/c2698a212205cf43d5bf2572eab349cc05f4ed85
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rf/rfdump/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/rf/rfdump/package.nix b/pkgs/by-name/rf/rfdump/package.nix
index bbaa4e2da755..5c9c40746e70 100644
--- a/pkgs/by-name/rf/rfdump/package.nix
+++ b/pkgs/by-name/rf/rfdump/package.nix
@@ -65,6 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "LIBS=-lexpat" ];
 
+  postInstall = ''
+    install -D $out/share/pixmaps/rfdump.png -t $out/share/icons/hicolor/128x128/apps
+    rm -r $out/share/pixmaps
+  '';
+
   meta = {
     description = "Tool to detect RFID-Tags and show their meta information";
     homepage = "https://www.rfdump.org/";
