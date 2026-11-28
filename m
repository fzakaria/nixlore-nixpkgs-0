From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rectangle: clean up build and respect the deployment target
Date: Sat, 28 Nov 2026 04:03:02 +0000
Message-ID: <594445.patch.9b8a080b3ab0@nixpkgs.nixlore.dev>
In-Reply-To: <594445@nixpkgs.nixlore.dev>
References: <594445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594445/commits/9b8a080b3ab0e5c776dec463a7f5bbcfcda1f472
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `-platform_version` to the linker correctly sets the metadata,
but using `-target` is necessary to ensure that availability checks are
implemented and enforced by the Swift compiler.

Also, remove workarounds for not having a new enough SDK.
---
 pkgs/by-name/re/rectangle/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
index 626acab4229a..a30258be60a3 100644
--- a/pkgs/by-name/re/rectangle/package.nix
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  apple-sdk_26,
   fetchFromGitHub,
   darwin,
   actool,
@@ -143,22 +142,6 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = [
-    apple-sdk_26
-  ];
-
-  postPatch = ''
-    # Requires the macOS 27 SDK, whose Swift interfaces are too new for our Swift
-    substituteInPlace Rectangle/AppDelegate.swift \
-      --replace-fail "newMenuItem.preferredImageVisibility = .visible" ""
-
-    # Annotate the closure type, otherwise the type checker times out
-    substituteInPlace Rectangle/MultiWindow/GridTiling.swift \
-      --replace-fail \
-        "let candidates = (0..<stages.count).map { step in" \
-        "let candidates = (0..<stages.count).map { (step: Int) -> Int in"
-  '';
-
   dontConfigure = true;
 
   buildPhase = ''
@@ -173,6 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     nixLog "building Sparkle stub framework"
     swiftc "''${commonSwiftFlags[@]}" -emit-module -emit-library \
+      -target ${stdenv.hostPlatform.swift.triple} \
       -module-name Sparkle -module-link-name Sparkle \
       -emit-module-path "$buildDir/Sparkle.swiftmodule" \
       -Xlinker -install_name -Xlinker "@rpath/Sparkle.framework/Sparkle" \
@@ -213,6 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     nixLog "compiling Rectangle (''${#rectSwiftFiles[@]} swift files)"
     swiftc "''${commonSwiftFlags[@]}" -emit-executable \
+      -target ${stdenv.hostPlatform.swift.triple} \
       -module-name Rectangle \
       -import-objc-header Rectangle/Rectangle-Bridging-Header.h \
       -I "$buildDir" -L "$buildDir" \
