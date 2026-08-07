From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lulu: 4.3.1 -> 4.5.1 and added metadata
Date: Fri, 07 Aug 2026 12:20:47 +0000
Message-ID: <550158.patch.9dec1311864d@nixpkgs.nixlore.dev>
In-Reply-To: <550158@nixpkgs.nixlore.dev>
References: <550158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550158/commits/9dec1311864de0e19a639e6b83f92fd37fa1e9e7
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lulu/package.nix | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lu/lulu/package.nix b/pkgs/by-name/lu/lulu/package.nix
index 6dc2ddbcd8a8..ed3ec27d359a 100644
--- a/pkgs/by-name/lu/lulu/package.nix
+++ b/pkgs/by-name/lu/lulu/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lulu";
-  version = "4.3.1";
+  version = "4.5.1";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/objective-see/LuLu/releases/download/v${finalAttrs.version}/LuLu_${finalAttrs.version}.dmg";
-    hash = "sha256-zANmUn8fQSMpX9EzKaCAMaZgr9JWB23asD5gdDZc75M=";
+    hash = "sha256-mPTTQn9Mb8z5aA/tIoeb6Qpa6B6A64YWwddYdVtrtiQ=";
   };
 
   nativeBuildInputs = [ undmg ];
@@ -41,12 +41,34 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Free open-source macOS firewall that alerts you to outgoing network connections";
+    longDescription = ''
+      Nearly every application makes network connections. So does malware.
+      LuLu is a free, open-source firewall that blocks unknown outgoing
+      connections, protecting your privacy and your Mac.
+    '';
     homepage = "https://objective-see.org/products/lulu.html";
+    downloadPage = "https://objective-see.org/products/lulu.html";
     changelog = "https://github.com/objective-see/LuLu/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    mainProgram = "LuLu";
-    maintainers = with lib.maintainers; [ philocalyst ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    identifiers = {
+      cpeParts = {
+        vendor = "objective-see";
+        product = "lulu";
+        version = finalAttrs.version;
+        target_sw = "macos";
+      };
+      purlParts = {
+        type = "github";
+        namespace = "objective-see";
+        name = "lulu";
+        version = finalAttrs.version;
+      };
+    };
+    maintainers = with lib.maintainers; [
+      KristijanZic
+      philocalyst
+    ];
   };
 })
