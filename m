From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsidplayfp: drop unused `unittest-cpp` dependency
Date: Wed, 17 Sep 2025 01:02:01 +0000
Message-ID: <443621.patch.fa355f2ab34d@nixpkgs.nixlore.dev>
In-Reply-To: <443621@nixpkgs.nixlore.dev>
References: <443621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443621/commits/fa355f2ab34d3457d6c0894cb778a50571d83dcb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced upstream with a vendored <https://github.com/neacsum/utpp>.
---
 pkgs/by-name/li/libsidplayfp/package.nix   | 3 ---
 pkgs/development/libraries/enchant/2.x.nix | 2 --
 2 files changed, 5 deletions(-)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index 69811579dfc4..d4b444fe50d2 100644
--- a/pkgs/by-name/li/libsidplayfp/package.nix
+++ b/pkgs/by-name/li/libsidplayfp/package.nix
@@ -13,7 +13,6 @@
   libgcrypt,
   perl,
   pkg-config,
-  unittest-cpp,
   xa,
 }:
 
@@ -53,8 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     libgcrypt
   ];
 
-  checkInputs = [ unittest-cpp ];
-
   enableParallelBuilding = true;
 
   configureFlags = [
diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
index a4b6497b68dc..9fb94552e577 100644
--- a/pkgs/development/libraries/enchant/2.x.nix
+++ b/pkgs/development/libraries/enchant/2.x.nix
@@ -10,7 +10,6 @@
   hspell,
   nuspell,
   libvoikko,
-  unittest-cpp,
 
   withHspell ? true,
   withAspell ? true,
@@ -58,7 +57,6 @@ stdenv.mkDerivation rec {
   ];
 
   checkInputs = [
-    unittest-cpp
   ];
 
   # libtool puts these to .la files
