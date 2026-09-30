From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdht: linux only in meta.platforms
Date: Wed, 30 Sep 2026 13:01:00 +0000
Message-ID: <568656.patch.a49937383d1b@nixpkgs.nixlore.dev>
In-Reply-To: <568656@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656/commits/a49937383d1be16138e6fea87ab98a8ae9769685
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing to on darwin
---
 pkgs/by-name/li/libdht/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdht/package.nix b/pkgs/by-name/li/libdht/package.nix
index 01b752817460..c85cfd3e6b50 100644
--- a/pkgs/by-name/li/libdht/package.nix
+++ b/pkgs/by-name/li/libdht/package.nix
@@ -40,7 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "BitTorrent DHT library";
     homepage = "https://www.irif.fr/~jch/software/bittorrent/";
     license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
+    # Build and install phases probably need minor adaptation to
+    # get working on darwin or other platforms.
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       dvn0
     ];
