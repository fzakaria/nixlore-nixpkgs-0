From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] losslesscut-bin: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:25 +0000
Message-ID: <511832.patch.448ea3018c25@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/448ea3018c256da96e6b9995e5d831c1aec72cce
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut-bin/build-from-windows.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut-bin/build-from-windows.nix b/pkgs/by-name/lo/losslesscut-bin/build-from-windows.nix
index 397161a82d45..b8d3a3237afc 100644
--- a/pkgs/by-name/lo/losslesscut-bin/build-from-windows.nix
+++ b/pkgs/by-name/lo/losslesscut-bin/build-from-windows.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  p7zip,
+  _7zz,
   pname,
   version,
   hash,
@@ -17,11 +17,13 @@ stdenvNoCC.mkDerivation {
     inherit hash;
   };
 
-  nativeBuildInputs = [ p7zip ];
+  nativeBuildInputs = [
+    _7zz
+  ];
 
   unpackPhase = ''
     runHook preUnpack
-    7z x "$src" -o"$sourceRoot"
+    7zz x "$src" -o"$sourceRoot"
     runHook postUnpack
   '';
 
