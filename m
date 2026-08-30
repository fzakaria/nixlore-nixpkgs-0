From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] swipeaerospace: update for new Swift packaging
Date: Sun, 30 Aug 2026 03:43:48 +0000
Message-ID: <557896.patch.1bd6df73005d@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/1bd6df73005df1b9ce0985b36bf7cb3737058a23
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Manually specify the path to BlueSocket. The new Swift packaging no
  longer wraps `swift`. Normally, the build system would handle this,
  but the SwipeAeroSpace packaging builds things manually; and
- Move modules and libraries to the standard locations (lib/swift/macosx
  and lib, respectively). The latter helps ld-wrapper find the dylib
  when linking BlueSocket.
---
 pkgs/by-name/sw/swipeaerospace/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index 9566311cf313..f6237185809f 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -44,7 +44,7 @@ let
         -emit-module \
         -module-name Socket \
         -emit-module-path "$buildDir/Socket.swiftmodule" \
-        -Xlinker -install_name -Xlinker "$out/lib/swift/libSocket.dylib" \
+        -Xlinker -install_name -Xlinker "$out/lib/libSocket.dylib" \
         Sources/Socket/*.swift \
         -o "$buildDir/libSocket.dylib"
 
@@ -54,9 +54,9 @@ let
     installPhase = ''
       runHook preInstall
 
-      mkdir -p "$out/lib/swift"
-      cp build/libSocket.dylib "$out/lib/swift/"
-      cp build/Socket.* "$out/lib/swift/"
+      mkdir -p "$out/lib/swift/macosx"
+      cp build/libSocket.dylib "$out/lib"
+      cp build/Socket.* "$out/lib/swift/macosx"
 
       runHook postInstall
     '';
@@ -123,6 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     done < <(find SwipeAeroSpace -name '*.swift' -print0)
 
     swiftc \
+      -I${lib.getDev blueSocket}/lib/swift/${stdenv.hostPlatform.swift.platform} \
       -O \
       -swift-version 5 \
       -parse-as-library \
