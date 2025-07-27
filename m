From: "prtzl" <matej.blagsic@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcc-arm-embedded-14: 14.2.Rel1 -> 14.3.Rel1
Date: Sun, 27 Jul 2025 16:31:19 +0000
Message-ID: <428874.patch.c25ea6a43901@nixpkgs.nixlore.dev>
In-Reply-To: <428874@nixpkgs.nixlore.dev>
References: <428874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428874/commits/c25ea6a439019671c6b70a1b2f1f72af1ea8c41f
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gc/gcc-arm-embedded-14/info-fix.patch     | 12 -------
 .../gc/gcc-arm-embedded-14/package.nix        | 35 +++----------------
 2 files changed, 4 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/gc/gcc-arm-embedded-14/info-fix.patch

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-14/info-fix.patch b/pkgs/by-name/gc/gcc-arm-embedded-14/info-fix.patch
deleted file mode 100644
index 5304fcc73002..000000000000
--- a/pkgs/by-name/gc/gcc-arm-embedded-14/info-fix.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/share/info/porting.info
-+++ b/share/info/porting.info
-@@ -16,9 +16,7 @@ a permission notice identical to this one.
- manual into another language, under the above conditions for modified
- versions.
- START-INFO-DIR-ENTRY
--START-INFO-DIR-ENTRY
- * Embed with GNU: (porting-).         Embed with GNU
--END-INFO-DIR-ENTRY
- END-INFO-DIR-ENTRY
- 
-    Copyright (C) 1993, 1994, 1995 Cygnus Support
diff --git a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
index 253705829c2e..c8c93ee3372c 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
@@ -6,19 +6,16 @@
   libxcrypt-legacy,
   xz,
   zstd,
-  makeBinaryWrapper,
-  darwin,
 }:
 
 stdenv.mkDerivation rec {
   pname = "gcc-arm-embedded";
-  version = "14.2.rel1";
+  version = "14.3.rel1";
 
   platform =
     {
       aarch64-darwin = "darwin-arm64";
       aarch64-linux = "aarch64";
-      x86_64-darwin = "darwin-x86_64";
       x86_64-linux = "x86_64";
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
@@ -28,25 +25,13 @@ stdenv.mkDerivation rec {
     # hashes obtained from location ${url}.sha256asc
     sha256 =
       {
-        aarch64-darwin = "c7c78ffab9bebfce91d99d3c24da6bf4b81c01e16cf551eb2ff9f25b9e0a3818";
-        aarch64-linux = "87330bab085dd8749d4ed0ad633674b9dc48b237b61069e3b481abd364d0a684";
-        x86_64-darwin = "2d9e717dd4f7751d18936ae1365d25916534105ebcb7583039eff1092b824505";
-        x86_64-linux = "62a63b981fe391a9cbad7ef51b17e49aeaa3e7b0d029b36ca1e9c3b2a9b78823";
+        aarch64-darwin = "30f4d08b219190a37cded6aa796f4549504902c53cfc3c7e044a8490b6eba1f7";
+        aarch64-linux = "2d465847eb1d05f876270494f51034de9ace9abe87a4222d079f3360240184d3";
+        x86_64-linux = "8f6903f8ceb084d9227b9ef991490413014d991874a1e34074443c2a72b14dbd";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
-  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    makeBinaryWrapper
-    darwin.sigtool
-  ];
-
-  patches = [
-    # fix double entry in share/info/porting.info
-    # https://github.com/NixOS/nixpkgs/issues/363902
-    ./info-fix.patch
-  ];
-
   dontConfigure = true;
   dontBuild = true;
   dontPatchELF = true;
@@ -75,17 +60,6 @@ stdenv.mkDerivation rec {
           ]
         } "$f" || true
       done
-    ''
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-      find "$out" -executable -type f | while read executable; do
-        ( \
-          install_name_tool \
-            -change "/usr/local/opt/zstd/lib/libzstd.1.dylib" "${lib.getLib zstd}/lib/libzstd.1.dylib" \
-            -change "/usr/local/opt/xz/lib/liblzma.5.dylib" "${lib.getLib xz}/lib/liblzma.5.dylib" \
-            "$executable" \
-          && codesign -f -s - "$executable" \
-        ) || true
-      done
     '';
 
   meta = with lib; {
@@ -106,7 +80,6 @@ stdenv.mkDerivation rec {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
-      "x86_64-darwin"
       "aarch64-darwin"
     ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
