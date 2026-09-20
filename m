From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyq: add darwin support
Date: Sun, 20 Sep 2026 06:29:26 +0000
Message-ID: <565146.patch.0962c0e549f1@nixpkgs.nixlore.dev>
In-Reply-To: <565146@nixpkgs.nixlore.dev>
References: <565146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565146/commits/0962c0e549f1d9d2f0332a0f1e522bc833e70baf
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copyq/package.nix | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/copyq/package.nix b/pkgs/by-name/co/copyq/package.nix
index e0f11443eeba..b3369c5d0e52 100644
--- a/pkgs/by-name/co/copyq/package.nix
+++ b/pkgs/by-name/co/copyq/package.nix
@@ -12,6 +12,7 @@
   miniaudio,
   pkg-config,
   kdePackages,
+  makeBinaryWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,9 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     kdePackages.extra-cmake-modules
     qt6.wrapQtAppsHook
-    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -38,6 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtsvg
     qt6.qttools
     qt6.qtdeclarative
+    kdePackages.qca
+    kdePackages.qtkeychain
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxfixes
     libxtst
@@ -48,22 +58,33 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.kstatusnotifieritem
     kdePackages.knotifications
     kdePackages.kguiaddons
-    kdePackages.qca
-    kdePackages.qtkeychain
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "WITH_QT6" true)
+    (lib.cmakeBool "WITH_NATIVE_NOTIFICATIONS" stdenv.hostPlatform.isLinux)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     (lib.cmakeFeature "MINIAUDIO_INCLUDE_DIR" "${lib.getInclude miniaudio}/include/miniaudio")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "MINIAUDIO_INCLUDE_DIR" "${miniaudio.src}")
   ];
 
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
+  # A symlink makes Qt miss the Cocoa platform plugin because it does not resolve the bundle path.
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/bin
+    makeBinaryWrapper "$out/CopyQ.app/Contents/MacOS/CopyQ" "$out/bin/copyq"
+  '';
+
   meta = {
     homepage = "https://hluk.github.io/CopyQ";
     description = "Clipboard Manager with Advanced Features";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ artturin ];
-    # NOTE: CopyQ supports windows and osx, but I cannot test these.
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "copyq";
   };
 })
