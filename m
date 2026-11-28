From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] swipeaerospace: ensure the build respects deployment target
Date: Sat, 28 Nov 2026 04:03:04 +0000
Message-ID: <594445.patch.3382ece307b6@nixpkgs.nixlore.dev>
In-Reply-To: <594445@nixpkgs.nixlore.dev>
References: <594445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594445/commits/3382ece307b636905b54e7bfe40adc789d5c414c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `-platform_version` to the linker correctly sets the metadata,
but using `-target` is necessary to ensure that availability checks are
implemented and enforced by the Swift compiler.
---
 pkgs/by-name/sw/swipeaerospace/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index b32afa3657f0..3f4ecdb65571 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -42,6 +42,7 @@ let
         -swift-version 5 \
         -emit-library \
         -emit-module \
+        -target ${stdenv.hostPlatform.swift.triple} \
         -module-name Socket \
         -emit-module-path "$buildDir/Socket.swiftmodule" \
         -Xlinker -install_name -Xlinker "$out/lib/libSocket.dylib" \
@@ -126,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
       -swift-version 5 \
       -parse-as-library \
       -module-name SwipeAeroSpace \
-      -Xlinker -platform_version -Xlinker macos -Xlinker 13.5 -Xlinker 26.0 \
+      -target ${stdenv.hostPlatform.swift.triple} \
       -framework AppKit \
       -framework Cocoa \
       -framework SwiftUI \
