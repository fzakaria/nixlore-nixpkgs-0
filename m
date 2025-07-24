From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alsa-plugins: remove use of with lib;
Date: Thu, 24 Jul 2025 14:22:57 +0000
Message-ID: <428074.patch.20029405b40a@nixpkgs.nixlore.dev>
In-Reply-To: <428074@nixpkgs.nixlore.dev>
References: <428074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428074/commits/20029405b40af4e8ece5b4e3ed44452ac1e55863
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-plugins/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
index 3dfba09e251d..40a93c2d8568 100644
--- a/pkgs/by-name/al/alsa-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-plugins/package.nix
@@ -31,11 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     speexdsp
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Various plugins for ALSA";
     homepage = "http://alsa-project.org/";
-    license = licenses.lgpl21;
-    maintainers = [ maintainers.marcweber ];
-    platforms = platforms.linux;
+    license = lib.licenses.lgpl21;
+    maintainers = [ lib.maintainers.marcweber ];
+    platforms = lib.platforms.linux;
   };
 })
