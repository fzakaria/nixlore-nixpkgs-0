From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/51] nettle_3: introduce top-level alias
Date: Mon, 07 Dec 2026 22:57:47 +0000
Message-ID: <598990.patch.9902a7885963@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/9902a78859631b9c1524798e605cf873b904239e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 148d76ace28f..7a705650692e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5745,8 +5745,9 @@ with pkgs;
         stdenv = if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv;
       };
 
-  nettle = import ../development/libraries/nettle { inherit callPackage fetchurl; };
+  nettle_3 = import ../development/libraries/nettle { inherit callPackage fetchurl; };
   nettle_4 = import ../development/libraries/nettle/4.nix { inherit callPackage fetchurl; };
+  nettle = nettle_3;
 
   libnghttp2 = nghttp2.lib;
 
