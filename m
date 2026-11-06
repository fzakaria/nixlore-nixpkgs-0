From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfrida-core: fix linking on musl
Date: Fri, 06 Nov 2026 01:03:48 +0000
Message-ID: <583834.patch.ead1deb9202d@nixpkgs.nixlore.dev>
In-Reply-To: <583834@nixpkgs.nixlore.dev>
References: <583834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583834/commits/ead1deb9202d698592d25ba07ed11f55416a286d
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfrida-core/package.nix | 51 ++++++++++++++++-------
 1 file changed, 36 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/li/libfrida-core/package.nix b/pkgs/by-name/li/libfrida-core/package.nix
index ec44d6bac209..0ea7571ac500 100644
--- a/pkgs/by-name/li/libfrida-core/package.nix
+++ b/pkgs/by-name/li/libfrida-core/package.nix
@@ -7,13 +7,16 @@
   jq,
   common-updater-scripts,
 }:
+let
+  sourceSetName = if stdenvNoCC.hostPlatform.isMusl then "musl" else "defaultLibc";
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "libfrida-core";
   version = "17.26.2";
 
   src =
-    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+    finalAttrs.passthru.sources.${sourceSetName}.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system} with libc ${sourceSetName}");
   dontUnpack = true;
 
   installPhase = ''
@@ -27,17 +30,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     sources = {
-      x86_64-linux = fetchurl {
-        url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-linux-x86_64.tar.xz";
-        hash = "sha256-bhdRm3Avgv+Lf7CNRLI5Mo3kyhpOY1Ky3dfS42fyPOw=";
+      defaultLibc = {
+        x86_64-linux = fetchurl {
+          url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-linux-x86_64.tar.xz";
+          hash = "sha256-bhdRm3Avgv+Lf7CNRLI5Mo3kyhpOY1Ky3dfS42fyPOw=";
+        };
+        aarch64-linux = fetchurl {
+          url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-linux-arm64.tar.xz";
+          hash = "sha256-07lF3f0qwPn1fFSNlTk3XgDOSv/s/IJ3CwzTdpDbuS0=";
+        };
+        aarch64-darwin = fetchurl {
+          url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-macos-arm64.tar.xz";
+          hash = "sha256-om+G9Pqxud5rSBk3YZfzSQBolKz6gT0ZjJ9p40B6crQ=";
+        };
       };
-      aarch64-linux = fetchurl {
-        url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-linux-arm64.tar.xz";
-        hash = "sha256-07lF3f0qwPn1fFSNlTk3XgDOSv/s/IJ3CwzTdpDbuS0=";
-      };
-      aarch64-darwin = fetchurl {
-        url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-macos-arm64.tar.xz";
-        hash = "sha256-om+G9Pqxud5rSBk3YZfzSQBolKz6gT0ZjJ9p40B6crQ=";
+      musl = {
+        x86_64-linux = fetchurl {
+          url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-linux-x86_64-musl.tar.xz";
+          hash = "sha256-oZKyHDdh8eDMP2jQa5DSZIxgAOclSJwuJu26f7VqcV0=";
+        };
+        aarch64-linux = fetchurl {
+          url = "https://github.com/frida/frida/releases/download/${finalAttrs.version}/frida-core-devkit-${finalAttrs.version}-linux-arm64-musl.tar.xz";
+          hash = "sha256-VNu/zZFD9UmX8zwmQE9ubQCHNilFnPxz0obbVzHA/FA=";
+        };
       };
     };
     updateScript = writeShellScript "update-libfrida-core" ''
@@ -54,8 +69,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         echo "The new version is the same as the old version."
         exit 0
       fi
-      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
-        update-source-version "libfrida-core" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+      for source in ${
+        lib.escapeShellArgs (
+          lib.concatMap (
+            libc: map (platform: "${libc}.${platform}") (builtins.attrNames finalAttrs.passthru.sources.${libc})
+          ) (builtins.attrNames finalAttrs.passthru.sources)
+        )
+      }; do
+        update-source-version "libfrida-core" "$NEW_VERSION" --ignore-same-version --source-key="sources.$source"
       done
     '';
   };
@@ -66,7 +87,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     changelog = "https://frida.re/news/";
     license = lib.licenses.wxWindowsException31;
     maintainers = with lib.maintainers; [ nilathedragon ];
-    platforms = builtins.attrNames finalAttrs.passthru.sources;
+    platforms = builtins.attrNames finalAttrs.passthru.sources.${sourceSetName};
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
