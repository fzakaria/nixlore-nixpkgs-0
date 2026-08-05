From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] copilot-language-server: trim bundled platform artifacts and use nodejs-slim
Date: Wed, 05 Aug 2026 05:05:59 +0000
Message-ID: <549390.patch.eb0aec1018d0@nixpkgs.nixlore.dev>
In-Reply-To: <549390@nixpkgs.nixlore.dev>
References: <549390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549390/commits/eb0aec1018d0e722c35b1b15478e232227317bb5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64269bb956c12a1366179a199a63af237d87a144)
---
 .../co/copilot-language-server/package.nix    | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 4548130f3bce..62674bc12924 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -4,10 +4,13 @@
   makeWrapper,
   fetchzip,
   nix-update-script,
-  nodejs,
+  nodejs-slim,
 
   testers,
 }:
+let
+  inherit (stdenvNoCC.hostPlatform.node) arch platform;
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "copilot-language-server";
   version = "1.495.0";
@@ -23,16 +26,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    nodejs
+    nodejs-slim
   ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/copilot-language-server
-    cp -r ./* $out/share/copilot-language-server/
+    server=$out/share/copilot-language-server
 
-    makeWrapper ${lib.getExe nodejs} $out/bin/copilot-language-server \
+    mkdir -p $server
+    cp -r ./* $server/
+
+    find "$server/node_modules/@github" -mindepth 1 -maxdepth 1 \
+      \( -name 'copilot-linux-*' -o -name 'copilot-darwin-*' -o -name 'copilot-win32-*' \) \
+      ! -name "copilot-${platform}-${arch}" -exec rm -rf {} +
+
+    find "$server/bin" "$server/compiled" -mindepth 1 -maxdepth 1 ! -name "${platform}" -exec rm -rf {} +
+    find "$server/bin/${platform}" "$server/compiled/${platform}" -mindepth 1 -maxdepth 1 ! -name "${arch}" -exec rm -rf {} +
+
+    find "$server/policy-templates" -mindepth 1 -maxdepth 1 ! -name "${platform}" -exec rm -rf {} +
+
+    find "$server" -name '*.map' -delete
+
+    makeWrapper ${lib.getExe nodejs-slim} $out/bin/copilot-language-server \
       --add-flags $out/share/copilot-language-server/main.js
 
     runHook postInstall
