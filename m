From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wine: add Darwin to llvm-mingw.nix
Date: Tue, 01 Dec 2026 15:42:17 +0000
Message-ID: <596152.patch.c3d98306e54a@nixpkgs.nixlore.dev>
In-Reply-To: <596152@nixpkgs.nixlore.dev>
References: <596152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596152/commits/c3d98306e54ac3a5546b1f8d65b8142a5ae9d3c3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/wine/llvm-mingw.nix             | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/emulators/wine/llvm-mingw.nix b/pkgs/applications/emulators/wine/llvm-mingw.nix
index 78ce2530b964..c5617dc7eb75 100644
--- a/pkgs/applications/emulators/wine/llvm-mingw.nix
+++ b/pkgs/applications/emulators/wine/llvm-mingw.nix
@@ -14,16 +14,20 @@ let
   version = "20260421";
 
   hostArch =
-    if stdenv.hostPlatform.isAarch64 then
-      "aarch64"
-    else if stdenv.hostPlatform.isx86_64 then
-      "x86_64"
+    if stdenv.hostPlatform.isDarwin then "universal" else stdenv.hostPlatform.parsed.cpu.name;
+
+  hostRelease =
+    if stdenv.hostPlatform.isDarwin then
+      "macos-${hostArch}"
+    else if stdenv.hostPlatform.isLinux then
+      "ubuntu-22.04-${hostArch}"
     else
       throw "llvm-mingw: unsupported host platform ${stdenv.hostPlatform.system}";
 
   hashes = {
-    aarch64 = "sha256-6c+lqTKQy4Utxaa5DM3iVUA6YzMmSL4XFHDKPBrTeCg=";
-    x86_64 = "sha256-+LjM53mv/qtHvK7Gzm6edosWYJSjZhI+9kstCzicwSE=";
+    aarch64-darwin = "sha256-vYWjl1cjgVzvKNu9LKLLDJJvazSKEqBFPzn3ryc8s/c=";
+    aarch64-linux = "sha256-6c+lqTKQy4Utxaa5DM3iVUA6YzMmSL4XFHDKPBrTeCg=";
+    x86_64-linux = "sha256-+LjM53mv/qtHvK7Gzm6edosWYJSjZhI+9kstCzicwSE=";
   };
 in
 stdenvNoCC.mkDerivation {
@@ -31,11 +35,11 @@ stdenvNoCC.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    url = "https://github.com/mstorsjo/llvm-mingw/releases/download/${version}/llvm-mingw-${version}-ucrt-ubuntu-22.04-${hostArch}.tar.xz";
-    hash = hashes.${hostArch};
+    url = "https://github.com/mstorsjo/llvm-mingw/releases/download/${version}/llvm-mingw-${version}-ucrt-${hostRelease}.tar.xz";
+    hash = hashes.${stdenv.hostPlatform.system};
   };
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isElf [ autoPatchelfHook ];
   buildInputs = [
     (lib.getLib stdenv.cc.cc) # libstdc++
     zlib
@@ -61,6 +65,7 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/mstorsjo/llvm-mingw";
     license = lib.licenses.zlib;
     platforms = [
+      "aarch64-darwin"
       "aarch64-linux"
       "x86_64-linux"
     ];
