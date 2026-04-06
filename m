From: "Igor Rzegocki" <igor@rzegocki.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsie: 5.0.0 -> 6.2.0
Date: Mon, 06 Apr 2026 19:58:15 +0000
Message-ID: <507361.patch.9e64032f7cfe@nixpkgs.nixlore.dev>
In-Reply-To: <507361@nixpkgs.nixlore.dev>
References: <507361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507361/commits/9e64032f7cfeff1fa7673191ac8df9b03e700003
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsie/package.nix | 44 +++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
index 7f2a6f1d8cdc..1066d16bfbd9 100644
--- a/pkgs/by-name/wh/whatsie/package.nix
+++ b/pkgs/by-name/wh/whatsie/package.nix
@@ -3,30 +3,43 @@
   lib,
   stdenv,
   cmake,
-  libx11,
-  libxcb,
   qt6,
+  linkFarm,
+  hunspellDictsChromium,
+  dictionaries ? [
+    hunspellDictsChromium.en-us
+  ],
 }:
 
+let
+  qtwebengineDictionaries = linkFarm "whatsie-qtwebengine-dictionaries" (
+    map (d: {
+      name = d.dictFileName;
+      path = d;
+    }) dictionaries
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "whatsie";
-  version = "5.0.0";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "keshavbhatt";
     repo = "whatsie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GVXwZZFfPqAmBrP95zleHc2PpMMBj/8xZdW4JpFdYVs=";
+    hash = "sha256-08kJolKPSzKslsUonbwUccpHuThLUCelgqfR8pksnoE=";
   };
 
   buildInputs = [
-    libx11
-    libxcb
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
     qt6.qtwebengine
   ];
 
   nativeBuildInputs = [
     cmake
+    qt6.qttools
     qt6.wrapQtAppsHook
   ];
 
@@ -34,6 +47,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  doCheck = true;
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    ctest --output-on-failure --exclude-regex '^tst_(permissions|freedesktop_notifier)$'
+
+    runHook postCheck
+  '';
+
+  postInstall = lib.optionalString (dictionaries != [ ]) ''
+    install -Dm444 -t $out/share/whatsie/qtwebengine_dictionaries \
+      ${qtwebengineDictionaries}/*.bdic
+  '';
+
   meta = {
     homepage = "https://github.com/keshavbhatt/whatsie";
     description = "Feature rich WhatsApp Client for Desktop Linux";
