From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lpac: use cmakeBool
Date: Thu, 21 Aug 2025 13:24:48 +0000
Message-ID: <435574.patch.321ef4778953@nixpkgs.nixlore.dev>
In-Reply-To: <435574@nixpkgs.nixlore.dev>
References: <435574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435574/commits/321ef47789534a97cbe21b97fa7be01490cd9599
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpac/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lp/lpac/package.nix b/pkgs/by-name/lp/lpac/package.nix
index 904bb7941ed0..3b43a5b4c300 100644
--- a/pkgs/by-name/lp/lpac/package.nix
+++ b/pkgs/by-name/lp/lpac/package.nix
@@ -30,9 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./lpac-version.patch ];
 
-  cmakeFlags =
-    optional withDrivers "-DLPAC_DYNAMIC_DRIVERS=on"
-    ++ optional withLibeuicc "-DLPAC_DYNAMIC_LIBEUICC=on";
+  cmakeFlags = [
+    (lib.cmakeBool "LPAC_DYNAMIC_DRIVERS" withDrivers)
+    (lib.cmakeBool "LPAC_DYNAMIC_LIBEUICC" withLibeuicc)
+  ];
 
   nativeBuildInputs = [
     cmake
