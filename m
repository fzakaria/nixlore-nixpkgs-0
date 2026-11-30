From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zint-qt: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 19:05:21 +0000
Message-ID: <595731.patch.5111aa83d8af@nixpkgs.nixlore.dev>
In-Reply-To: <595731@nixpkgs.nixlore.dev>
References: <595731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595731/commits/5111aa83d8afda1e93dbd597ff0cb1fbda2d88c4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zi/zint-qt/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/zi/zint-qt/package.nix b/pkgs/by-name/zi/zint-qt/package.nix
index a920c04ce231..f119be26015b 100644
--- a/pkgs/by-name/zi/zint-qt/package.nix
+++ b/pkgs/by-name/zi/zint-qt/package.nix
@@ -8,6 +8,7 @@
   qt6,
   versionCheckHook,
   zlib,
+  testers,
   withGUI ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -53,6 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ZINT_QT6" true) # do not use Qt 5
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   doInstallCheck = true;
   nativeCheckInputs = [ versionCheckHook ];
 
@@ -62,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 -t $out/share/icons/hicolor/scalable/apps $src/frontend_qt/images/scalable/zint-qt.svg
   '';
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
+
   meta = {
     description = "Barcode generating tool and library";
     longDescription = ''
@@ -75,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.azahi ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "zint" ];
     mainProgram = "zint${lib.optionalString withGUI "-qt"}";
   };
 })
