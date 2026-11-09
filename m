From: "Cosipa" <cosipa@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zap: install desktop icons
Date: Mon, 09 Nov 2026 23:10:20 +0000
Message-ID: <585770.patch.79f383393581@nixpkgs.nixlore.dev>
In-Reply-To: <585770@nixpkgs.nixlore.dev>
References: <585770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585770/commits/79f3833935813b3c631dd7393f8a2970da44fabd
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install upstream PNGs from the bundled JAR so desktop launchers
can resolve the existing Icon=zap entry.

Assisted-by: pi (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/za/zap/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zap/package.nix b/pkgs/by-name/za/zap/package.nix
index 09eb0d8aca0a..83af16ef821f 100644
--- a/pkgs/by-name/za/zap/package.nix
+++ b/pkgs/by-name/za/zap/package.nix
@@ -6,6 +6,7 @@
   makeDesktopItem,
   copyDesktopItems,
   runtimeShell,
+  unzip,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,7 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ jre ];
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    unzip
+  ];
 
   # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
   version_tag = "20012000";
@@ -46,6 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     cp -pR . "$out/share/zap/"
 
+    for size in 16 32 48 64 128 256 512 1024; do
+      iconDir="$out/share/icons/hicolor/''${size}x''${size}/apps"
+      mkdir -p "$iconDir"
+      unzip -p "zap-${finalAttrs.version}.jar" "resource/zap''${size}x''${size}.png" > "$iconDir/zap.png"
+    done
+
     cat >> "$out/bin/zap" << EOF
     #!${runtimeShell}
     export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
