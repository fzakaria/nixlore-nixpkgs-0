From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wechat: add sources.json
Date: Mon, 19 Oct 2026 08:21:10 +0000
Message-ID: <575877.patch.7402866bcf2c@nixpkgs.nixlore.dev>
In-Reply-To: <575877@nixpkgs.nixlore.dev>
References: <575877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575877/commits/7402866bcf2c5f24cd1f46fd1d349a21fed393e0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8941b86714968bd220fba77912fac5d0ffd149b)
---
 pkgs/by-name/we/wechat/darwin.nix   |  2 +
 pkgs/by-name/we/wechat/linux.nix    |  8 ++-
 pkgs/by-name/we/wechat/package.nix  | 79 +++++++++++------------------
 pkgs/by-name/we/wechat/sources.json | 23 +++++++++
 4 files changed, 63 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/we/wechat/sources.json

diff --git a/pkgs/by-name/we/wechat/darwin.nix b/pkgs/by-name/we/wechat/darwin.nix
index 3ecc69dba97a..070b1a5c6125 100644
--- a/pkgs/by-name/we/wechat/darwin.nix
+++ b/pkgs/by-name/we/wechat/darwin.nix
@@ -3,6 +3,7 @@
   version,
   src,
   meta,
+  passthru ? { },
   stdenvNoCC,
   _7zz,
 }:
@@ -13,6 +14,7 @@ stdenvNoCC.mkDerivation {
     version
     src
     meta
+    passthru
     ;
 
   # dmg is APFS formatted
diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
index 6c0773050cce..a03c897b9ebb 100644
--- a/pkgs/by-name/we/wechat/linux.nix
+++ b/pkgs/by-name/we/wechat/linux.nix
@@ -3,6 +3,7 @@
   version,
   src,
   meta,
+  passthru ? { },
   appimageTools,
 }:
 
@@ -15,7 +16,12 @@ let
   };
 in
 appimageTools.wrapAppImage {
-  inherit pname version meta;
+  inherit
+    pname
+    version
+    meta
+    passthru
+    ;
 
   src = appimageContents;
 
diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index 2e57b779d37b..e3e6178f2f0a 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -1,12 +1,15 @@
 {
-  callPackage,
-  fetchurl,
   lib,
   stdenvNoCC,
+  callPackage,
+  fetchurl,
 }:
 
 let
-  inherit (stdenvNoCC.hostPlatform) system;
+  inherit (stdenvNoCC.hostPlatform) system isDarwin;
+
+  sources = lib.importJSON ./sources.json;
+  source = sources.${system} or (throw "Unsupported system: ${system}");
 
   pname = "wechat";
   meta = {
@@ -17,53 +20,33 @@ let
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = with lib.maintainers; [ prince213 ];
     mainProgram = "wechat";
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
+    platforms = lib.attrNames sources;
   };
 
-  sources =
-    let
-      # https://dldir1.qq.com/weixin/mac/mac-release.xml
-      any-darwin =
-        let
-          version = "4.1.8.106-37335";
-          version' = lib.replaceString "-" "_" version;
-        in
-        {
-          inherit version;
-          src = fetchurl {
-            url = "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_${version'}.dmg";
-            hash = "sha256-lygjqWbNqh9fCnhbyfEhnRdKdfQ9MOwPv5unqwJJsvE=";
-          };
-        };
-    in
-    {
-      aarch64-darwin = any-darwin;
-      x86_64-darwin = any-darwin;
-      # use https://web.archive.org/save to archive the Linux versions
-      # add `if_` at the end of timestamps to avoid toolbar insertion
-      # for a more complicated guide, see https://en.wikipedia.org/wiki/Help:Using_the_Wayback_Machine
-      aarch64-linux = {
-        version = "4.1.1.4";
-        src = fetchurl {
-          url = "https://web.archive.org/web/20260311102559if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage";
-          hash = "sha256-YlWJxT62tXDaNwYVpsPMC5elFH8fsbI1HjTQn6ePiPo=";
-        };
-      };
-      x86_64-linux = {
-        version = "4.1.1.4";
-        src = fetchurl {
-          url = "https://web.archive.org/web/20260311102439if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage";
-          hash = "sha256-XxAvFnlljqurGPDgRr+DnuCKbdVvgXBPh02DLHY3Oz8=";
-        };
-      };
-    };
 in
-callPackage (if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
+callPackage (if isDarwin then ./darwin.nix else ./linux.nix) {
   inherit pname meta;
-  inherit (sources.${system} or (throw "Unsupported system: ${system}")) version src;
+  inherit (source) version;
+  src =
+    if isDarwin then
+      fetchurl source.src
+    else
+      # Try upstream first as Wayback Machine is slow in China (where most users are located)
+      fetchurl {
+        inherit (source.src) url hash;
+        netrcPhase = ''
+          touch netrc
+
+          url=${lib.escapeShellArg source.upstream.url}
+          crc=${lib.escapeShellArg source.upstream."x-cos-hash-crc64ecma"}
+          ver=${lib.escapeShellArg source.upstream."x-cos-version-id"}
+
+          if actual=$(curl -fsSIL -o /dev/null -w '%header{x-cos-hash-crc64ecma}:%header{x-cos-version-id}' "$url") && [[ "$actual" == "$crc:$ver" ]]; then
+            urls=("$url")
+          fi
+        '';
+      };
+  passthru = {
+    updateScript = ./update.py;
+  };
 }
diff --git a/pkgs/by-name/we/wechat/sources.json b/pkgs/by-name/we/wechat/sources.json
new file mode 100644
index 000000000000..37938d8aa106
--- /dev/null
+++ b/pkgs/by-name/we/wechat/sources.json
@@ -0,0 +1,23 @@
+{
+  "aarch64-darwin": {
+    "version": "4.1.13.59-269627",
+    "src": {
+      "url": "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_4.1.13.59_269627.dmg",
+      "hash": "sha256-45zrtADGKikIfN+BQRMR74Pnmr4VHfXShamWEnOTdOk="
+    }
+  },
+  "x86_64-linux": {
+    "version": "4.1.13.8",
+    "src": {
+      "url": "https://web.archive.org/web/20260818044436if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage",
+      "hash": "sha256-RX26ArkbAxzdRBLu4HT7v/udnQax5Q/Bgi00hw4RSZA="
+    }
+  },
+  "aarch64-linux": {
+    "version": "4.1.13.8",
+    "src": {
+      "url": "https://web.archive.org/web/20260818044444if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage",
+      "hash": "sha256-RLHhac3wSS1C9rx3GsA07Tp1EzxSf2LLBMyPtrECnUY="
+    }
+  }
+}
