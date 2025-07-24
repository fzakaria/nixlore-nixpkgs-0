From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] dmenu-wayland: modernize
Date: Thu, 24 Jul 2025 02:08:07 +0000
Message-ID: <427942.patch.86fe2555d72d@nixpkgs.nixlore.dev>
In-Reply-To: <427942@nixpkgs.nixlore.dev>
References: <427942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427942/commits/86fe2555d72dbfd6e3c12b43d1af37e9c9774dea
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmenu-wayland/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dm/dmenu-wayland/package.nix b/pkgs/by-name/dm/dmenu-wayland/package.nix
index eb9a12416714..0c5fbb9a360a 100644
--- a/pkgs/by-name/dm/dmenu-wayland/package.nix
+++ b/pkgs/by-name/dm/dmenu-wayland/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation {
   pname = "dmenu-wayland";
-  version = "unstable-2023-05-18";
+  version = "0-unstable-2023-05-18";
 
   src = fetchFromGitHub {
     owner = "nyyManni";
@@ -63,12 +63,12 @@ stdenv.mkDerivation {
       --prefix PATH : $out/bin
   '';
 
-  meta = with lib; {
-    license = licenses.mit;
-    platforms = platforms.linux;
+  meta = {
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
     description = "Efficient dynamic menu for wayland (wlroots)";
     homepage = "https://github.com/nyyManni/dmenu-wayland";
-    maintainers = with maintainers; [ rewine ];
+    maintainers = with lib.maintainers; [ rewine ];
     mainProgram = "dmenu-wl";
   };
 }
