From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/42] volatility2-bin: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:59 +0000
Message-ID: <597089.patch.a9b49d582aa8@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/a9b49d582aa852a14a023528e879d0e69bdc4bb0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volatility2-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/volatility2-bin/package.nix b/pkgs/by-name/vo/volatility2-bin/package.nix
index 2e3ce9b38c5d..086601ea8307 100644
--- a/pkgs/by-name/vo/volatility2-bin/package.nix
+++ b/pkgs/by-name/vo/volatility2-bin/package.nix
@@ -3,7 +3,7 @@
   fetchzip,
   lib,
   autoPatchelfHook,
-  libz,
+  zlib,
 }:
 let
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontStrip = true;
 
   buildInputs = [
-    libz
+    zlib
   ];
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     install $src/volatility_2.6_${suffix} -D -T $out/bin/volatility2
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
       ${stdenv.cc.targetPrefix}install_name_tool \
-        -change /usr/lib/libz.1.dylib "${libz}/lib/libz.1.dylib" \
+        -change /usr/lib/libz.1.dylib "${zlib}/lib/libz.1.dylib" \
         $out/bin/volatility2
     ''}
     ln -s $out/bin/volatility2 $out/bin/vol2
