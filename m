From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xemu: simplify icon installation loop
Date: Sun, 07 Sep 2025 10:58:41 +0000
Message-ID: <440881.patch.e1675079d988@nixpkgs.nixlore.dev>
In-Reply-To: <440881@nixpkgs.nixlore.dev>
References: <440881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440881/commits/e1675079d988e7a78ae5626f6263557da55707c8
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/xe/xemu/package.nix | 42 ++++++++++++--------------------
 1 file changed, 15 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index d90e3c422122..5ade5c516c72 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -123,33 +123,21 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace ./build.ninja --replace /usr/bin/env $(which env)
   '';
 
-  installPhase =
-    let
-      installIcon = resolution: ''
-        install -Dm644 -T ../ui/icons/xemu_${resolution}.png \
-          $out/share/icons/hicolor/${resolution}/apps/xemu.png
-      '';
-    in
-    ''
-      runHook preInstall
-
-      install -Dm755 -T qemu-system-i386 $out/bin/xemu
-    ''
-    + (lib.concatMapStringsSep "\n" installIcon [
-      "16x16"
-      "24x24"
-      "32x32"
-      "48x48"
-      "128x128"
-      "256x256"
-      "512x512"
-    ])
-    + "\n"
-    + ''
-      install -Dm644 -T ../ui/xemu.desktop $out/share/applications/xemu.desktop
-
-      runHook postInstall
-    '';
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -T qemu-system-i386 $out/bin/xemu
+
+    for resolution in 16x16 24x24 32x32 48x48 128x128 256x256 512x512
+    do
+      install -Dm644 -T ../ui/icons/xemu_$resolution.png \
+        $out/share/icons/hicolor/$resolution/apps/xemu.png
+    done
+
+    install -Dm644 -T ../ui/xemu.desktop $out/share/applications/xemu.desktop
+
+    runHook postInstall
+  '';
 
   meta = {
     homepage = "https://xemu.app/";
