From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdk-sdk: support aarch64-darwin
Date: Mon, 03 Aug 2026 11:14:25 +0000
Message-ID: <548773.patch.e4745011dfbf@nixpkgs.nixlore.dev>
In-Reply-To: <548773@nixpkgs.nixlore.dev>
References: <548773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548773/commits/e4745011dfbfd4609d1d5f0b42ed233710033432
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdk-sdk/package.nix | 85 ++++++++++++++++++++---------
 1 file changed, 60 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/md/mdk-sdk/package.nix b/pkgs/by-name/md/mdk-sdk/package.nix
index 5901881abcc7..0393fc617c5b 100644
--- a/pkgs/by-name/md/mdk-sdk/package.nix
+++ b/pkgs/by-name/md/mdk-sdk/package.nix
@@ -29,20 +29,40 @@ let
       aarch64-linux = "arm64";
       x86_64-linux = "amd64";
     }
-    .${stdenv.hostPlatform.system};
-in
-stdenv.mkDerivation rec {
-  pname = "mdk-sdk";
+    .${stdenv.hostPlatform.system} or "";
+
   version = "0.35.1";
 
-  src = fetchurl {
+  linux = {
     url = "https://github.com/wang-bin/mdk-sdk/releases/download/v${version}/mdk-sdk-linux.tar.xz";
     hash = "sha256-qdsYWu0bRRhPTbOEeGBFhPdk3S2JpqroOz+gd3KMDts=";
   };
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  darwin = {
+    url = "https://github.com/wang-bin/mdk-sdk/releases/download/v${version}/mdk-sdk-apple.tar.xz";
+    hash = "sha256-u70LG4SiQnP9Fh0MEo7DHX1ISAvq37A9D0FMIOU/aAY=";
+  };
+
+  sources = {
+    aarch64-linux = linux;
+    x86_64-linux = linux;
+    aarch64-darwin = darwin;
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation {
+  pname = "mdk-sdk";
+  inherit version;
+
+  src = fetchurl { inherit (source) url hash; };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
-  buildInputs = [
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     gcc-unwrapped
     libx11
@@ -61,34 +81,49 @@ stdenv.mkDerivation rec {
     fribidi
   ];
 
-  appendRunpaths = lib.makeLibraryPath [
-    libva
-    libvdpau
-    addDriverRunpath.driverLink
+  appendRunpaths = lib.optionalString stdenv.hostPlatform.isLinux (
+    lib.makeLibraryPath [
+      libva
+      libvdpau
+      addDriverRunpath.driverLink
+    ]
+  );
+
+  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [
+    "librockchip_mpp.so.1"
   ];
 
-  autoPatchelfIgnoreMissingDeps = [ "librockchip_mpp.so.1" ];
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+
+        mkdir -p $out/lib $out/Frameworks
+        cp -a lib/mdk.xcframework/macos-arm64_x86_64/mdk.framework $out/lib/
+        cp -a lib/cmake $out/lib/cmake
+        ln -s ../lib/mdk.framework $out/Frameworks/mdk.framework
+        cp -a include $out/include
 
-  installPhase = ''
-    runHook preInstall
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
 
-    mkdir $out
-    cp -r include $out/include
-    cp -r lib/${arch} $out/lib
-    cp -r lib/cmake $out/lib/cmake
-    ln -s . $out/lib/${arch}
+        mkdir $out
+        cp -r include $out/include
+        cp -r lib/${arch} $out/lib
+        cp -r lib/cmake $out/lib/cmake
+        ln -s . $out/lib/${arch}
 
-    runHook postInstall
-  '';
+        runHook postInstall
+      '';
 
   meta = {
     description = "Multimedia development kit";
     homepage = "https://github.com/wang-bin/mdk-sdk";
     license = lib.licenses.unfree;
     maintainers = [ ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = builtins.attrNames sources;
   };
 }
