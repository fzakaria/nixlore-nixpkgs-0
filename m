From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codegraph: fix node segfault
Date: Tue, 20 Oct 2026 17:49:39 +0000
Message-ID: <576488.patch.05b51d2e09dc@nixpkgs.nixlore.dev>
In-Reply-To: <576488@nixpkgs.nixlore.dev>
References: <576488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576488/commits/05b51d2e09dca294b450624364c60146b7ab0cee
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codegraph/package.nix | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/co/codegraph/package.nix b/pkgs/by-name/co/codegraph/package.nix
index 1e0ef1a59d1d..c0a315bfbae6 100644
--- a/pkgs/by-name/co/codegraph/package.nix
+++ b/pkgs/by-name/co/codegraph/package.nix
@@ -1,16 +1,15 @@
 {
   lib,
   stdenv,
+  testers,
   fetchurl,
   autoPatchelfHook,
   makeWrapper,
+  nodejs-slim,
   writeShellScript,
   curl,
   common-updater-scripts,
   gnused,
-  cctools,
-  darwin,
-  rcodesign,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,10 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
-    rcodesign
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
@@ -55,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/lib/codegraph
     cp -r lib $out/lib/codegraph/lib
-    cp node $out/lib/codegraph/node
+    ln -s ${lib.getExe nodejs-slim} $out/lib/codegraph/node
 
     install -Dm 755 bin/codegraph $out/lib/codegraph/bin/codegraph
 
@@ -65,13 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    '${lib.getExe' cctools "${cctools.targetPrefix}install_name_tool"}' $out/lib/codegraph/node \
-      -change /usr/lib/libicucore.A.dylib '${lib.getLib darwin.ICU}/lib/libicucore.A.dylib'
-    '${lib.getExe rcodesign}' sign --code-signature-flags linker-signed $out/lib/codegraph/node
-  '';
-
   passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
     sources = {
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/colbymchenry/codegraph/releases/download/v${finalAttrs.version}/codegraph-darwin-arm64.tar.gz";
