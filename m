From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] networkmanager: make passthru tests an unnested attrset
Date: Sun, 02 Aug 2026 00:44:45 +0000
Message-ID: <548280.patch.a61e0179cbd3@nixpkgs.nixlore.dev>
In-Reply-To: <548280@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280/commits/a61e0179cbd354668f53825f412577d043ed9e8c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way they get picked up by `nix-build -A networkmanager.tests`.
---
 pkgs/by-name/ne/networkmanager/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index 0ed904f95df5..3dfd4067399f 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -260,9 +260,7 @@ stdenv.mkDerivation (finalAttrs: {
       odd-unstable = true;
       url = "https://gitlab.freedesktop.org/NetworkManager/NetworkManager.git";
     };
-    tests = {
-      inherit (nixosTests.networking) networkmanager;
-    };
+    tests = nixosTests.networking.networkmanager;
   };
 
   meta = {
