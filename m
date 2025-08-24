From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] airwave: fix build
Date: Sun, 24 Aug 2025 15:50:04 +0000
Message-ID: <436509.patch.e23ae76f9ee9@nixpkgs.nixlore.dev>
In-Reply-To: <436509@nixpkgs.nixlore.dev>
References: <436509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436509/commits/e23ae76f9ee9eddc706c4285e116f577c6ee82d8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwave/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ai/airwave/package.nix b/pkgs/by-name/ai/airwave/package.nix
index 688088085810..6a13aeec89ff 100644
--- a/pkgs/by-name/ai/airwave/package.nix
+++ b/pkgs/by-name/ai/airwave/package.nix
@@ -26,11 +26,6 @@ let
     wineBuild = "wineWow";
   };
 
-  wine-xembed = wine-wow64.overrideDerivation (oldAttrs: {
-    patchFlags = [ "-p2" ];
-    patches = [ "${airwave-src}/fix-xembed-wine-windows.patch" ];
-  });
-
 in
 
 multiStdenv.mkDerivation {
@@ -49,17 +44,20 @@ multiStdenv.mkDerivation {
     file
     libX11
     qt5.qtbase
-    wine-xembed
+    wine-wow64
   ];
 
   postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.11)" "cmake_minimum_required(VERSION 3.10)"
+
     # Binaries not used directly should land in libexec/.
     substituteInPlace src/common/storage.cpp --replace '"/bin"' '"/libexec"'
 
     # For airwave-host-32.exe.so, point wineg++ to 32-bit versions of
     # these libraries, as $NIX_LDFLAGS contains only 64-bit ones.
     substituteInPlace src/host/CMakeLists.txt --replace '-m32' \
-      '-m32 -L${wine-xembed}/lib -L${wine-xembed}/lib/wine -L${multiStdenv.cc.libc.out}/lib/32'
+      '-m32 -L${wine-wow64}/lib -L${wine-wow64}/lib/wine -L${multiStdenv.cc.libc.out}/lib/32'
   '';
 
   # libstdc++.so link gets lost in 64-bit executables during
@@ -75,8 +73,8 @@ multiStdenv.mkDerivation {
     mv $out/bin $out/libexec
     mkdir $out/bin
     mv $out/libexec/airwave-manager $out/bin
-    wrapProgram $out/libexec/airwave-host-32.exe --set WINELOADER ${wine-xembed}/bin/wine
-    wrapProgram $out/libexec/airwave-host-64.exe --set WINELOADER ${wine-xembed}/bin/wine64
+    wrapProgram $out/libexec/airwave-host-32.exe --set WINELOADER ${wine-wow64}/bin/wine
+    wrapProgram $out/libexec/airwave-host-64.exe --set WINELOADER ${wine-wow64}/bin/wine64
   '';
 
   meta = {
