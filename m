From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrplay: 3.15.1 -> 3.15.2
Date: Fri, 30 Oct 2026 12:25:55 +0000
Message-ID: <580959.patch.5d5f5439844f@nixpkgs.nixlore.dev>
In-Reply-To: <580959@nixpkgs.nixlore.dev>
References: <580959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580959/commits/5d5f5439844f9d4b7952c3eb7cc7dbd6bc720409
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrplay/linux.nix   | 15 ++++++++++++---
 pkgs/by-name/sd/sdrplay/package.nix |  6 ++++--
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sd/sdrplay/linux.nix b/pkgs/by-name/sd/sdrplay/linux.nix
index 48fc7a86c692..f375b996094d 100644
--- a/pkgs/by-name/sd/sdrplay/linux.nix
+++ b/pkgs/by-name/sd/sdrplay/linux.nix
@@ -11,7 +11,16 @@
   libusb1,
 }:
 let
-  arch = stdenv.hostPlatform.qemuArch;
+  binaryDirs = {
+    "armv7l" = "armhf";
+    "aarch64" = "arm64";
+    "x86_64" = "amd64";
+  };
+
+  binDir =
+    binaryDirs.${stdenv.hostPlatform.parsed.cpu.name}
+      or (throw "Architecture ${stdenv.hostPlatform.parsed.cpu.name} not supported");
+
 in
 stdenv.mkDerivation rec {
   inherit
@@ -45,10 +54,10 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/{bin,lib,include,lib/udev/rules.d}
     libName="libsdrplay_api"
-    cp "${arch}/$libName.so.$majorMinorVersion" $out/lib/
+    cp "${binDir}/$libName.so.$majorMinorVersion" $out/lib/
     ln -s "$out/lib/$libName.so.$majorMinorVersion" "$out/lib/$libName.so.$majorVersion"
     ln -s "$out/lib/$libName.so.$majorVersion" "$out/lib/$libName.so"
-    cp "${arch}/sdrplay_apiService" $out/bin/
+    cp "${binDir}/sdrplay_apiService" $out/bin/
     cp -r inc/* $out/include/
     awk 'index($0, "cat > /etc/udev/rules.d/66-sdrplay.rules"){flag=1; next} /EOF/{flag=0} flag' install_lib.sh > $out/lib/udev/rules.d/66-sdrplay.rules
   '';
diff --git a/pkgs/by-name/sd/sdrplay/package.nix b/pkgs/by-name/sd/sdrplay/package.nix
index 5644e1bf5ede..96d955f24652 100644
--- a/pkgs/by-name/sd/sdrplay/package.nix
+++ b/pkgs/by-name/sd/sdrplay/package.nix
@@ -6,12 +6,12 @@
 }:
 
 let
-  version = "3.15.1";
+  version = "3.15.2";
 
   sources = rec {
     x86_64-linux = {
       url = "https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-${version}.run";
-      hash = "sha256-CTcyv10Xz9G2LqHh4qOW9tKBEcB+rztE2R7xJIU4QBQ=";
+      hash = "sha256-OpfKdkJju+dvsPIiDmQIlCNX6IZMGeFAim1ph684L+M=";
     };
 
     aarch64-darwin = {
@@ -20,6 +20,8 @@ let
     };
 
     aarch64-linux = x86_64-linux;
+
+    armv7l-linux = x86_64-linux;
   };
 
   platforms = lib.attrNames sources;
