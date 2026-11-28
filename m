From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] stats: remove workarounds and respect the deployment target
Date: Sat, 28 Nov 2026 04:03:03 +0000
Message-ID: <594445.patch.961000801c95@nixpkgs.nixlore.dev>
In-Reply-To: <594445@nixpkgs.nixlore.dev>
References: <594445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594445/commits/961000801c959f7bcdbdb8c46cd073d5992c832e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `-platform_version` to the linker correctly sets the metadata,
but using `-target` is necessary to ensure that availability checks are
implemented and enforced by the Swift compiler.

Also, remove Swift 5.10 workarounds. We have Swift 6.4 now.
---
 pkgs/by-name/st/stats/package.nix | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 764252857e45..18d4139e0cba 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -96,19 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
   # Stats uses IOReport private API symbols declared in bridging headers
   env.NIX_LDFLAGS = "-lIOReport";
 
-  # Swift 5.10 doesn't support trailing commas in argument lists (Swift 6 feature)
-  # Remove them from all Swift source files
-  postPatch = ''
-    find . -name '*.swift' -exec perl -0777 -pi -e '
-      s/,(\s*\))/$1/g;
-      s/\@retroactive //g;
-    ' {} +
-
-    # CWPHYMode.mode11be (WiFi 7) requires macOS 15+ SDK; @unknown default covers it
-    sed -i '/mode11be/d' Modules/Net/readers.swift
-
-  '';
-
   dontConfigure = true;
 
   buildPhase = ''
@@ -123,10 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
       -Xcc -IKit/lldb/include
       -Xcc -I${leveldb.dev}/include/leveldb
       -disable-bridging-pch
-      # Stamp binaries with macOS 26 SDK version so the system applies Liquid Glass UI
-      # The Swift compiler in nixpkgs uses SDK 14 headers (which compile fine), but without
-      # this flag the linker records SDK 14 and macOS withholds it (Liquid Glass)
-      -Xlinker -platform_version -Xlinker macos -Xlinker 14.0 -Xlinker 26.0
+      -target ${stdenv.hostPlatform.swift.triple}
     )
 
     buildFramework() {
