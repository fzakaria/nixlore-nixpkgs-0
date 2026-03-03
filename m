From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awakened-poe-trade: add commandLineArgs
Date: Tue, 03 Mar 2026 06:57:34 +0000
Message-ID: <496108.patch.6c5320b6dc61@nixpkgs.nixlore.dev>
In-Reply-To: <496108@nixpkgs.nixlore.dev>
References: <496108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496108/commits/6c5320b6dc61a42e1e66575ca3512c4fe5ddf4a7
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awakened-poe-trade/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awakened-poe-trade/package.nix b/pkgs/by-name/aw/awakened-poe-trade/package.nix
index fcc8d734b5f3..86009f10cc62 100644
--- a/pkgs/by-name/aw/awakened-poe-trade/package.nix
+++ b/pkgs/by-name/aw/awakened-poe-trade/package.nix
@@ -9,6 +9,7 @@
   libxt,
 
   nix-update-script,
+  commandLineArgs ? [ ],
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -a ${finalAttrs.passthru.appImageContents}/usr/share/icons $out/share
 
     substituteInPlace $out/share/applications/awakened-poe-trade.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=awakened-poe-trade'
+      --replace-fail 'Exec=AppRun' 'Exec=awakened-poe-trade ${lib.escapeShellArgs commandLineArgs}'
 
     runHook postInstall
   '';
@@ -51,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     makeWrapper ${lib.getExe electron} $out/bin/awakened-poe-trade \
       --add-flags $out/share/awakened-poe-trade/resources/app.asar \
+      ${
+        lib.optionalString (commandLineArgs != [ ]) "--add-flags ${lib.escapeShellArgs commandLineArgs}"
+      } \
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           libxtst
