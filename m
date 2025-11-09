From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] budgie-analogue-clock-applet: Support budgie-desktop 10.9.4
Date: Sun, 09 Nov 2025 15:33:07 +0000
Message-ID: <460083.patch.8eca5533464b@nixpkgs.nixlore.dev>
In-Reply-To: <460083@nixpkgs.nixlore.dev>
References: <460083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460083/commits/8eca5533464b9e1ff884ebc908e363faa7a7af6c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to budgie-2.0.
---
 .../bu/budgie-analogue-clock-applet/package.nix    | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix b/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
index f2c93edc49b6..d050b32d7ff1 100644
--- a/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
@@ -8,6 +8,7 @@
   vala,
   budgie-desktop,
   gtk3,
+  gtk-layer-shell,
   libpeas2,
   nix-update-script,
 }:
@@ -33,15 +34,22 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     budgie-desktop
     gtk3
+    gtk-layer-shell
     libpeas2
   ];
 
   postPatch = ''
-    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
-    substituteInPlace meson.build \
-      --replace-fail "dependency('libpeas-1.0')" "dependency('libpeas-2')"
+    # https://github.com/samlane-ma/analogue-clock-applet/issues/7
+    substituteInPlace budgie-analogue-clock-widget/src/meson.build \
+      --replace-fail "dependency('budgie-raven-plugin-1.0')" "dependency('budgie-raven-plugin-2.0')"
   '';
 
+  mesonFlags = [
+    # The meson option actually enables libpeas2 support
+    # https://github.com/BuddiesOfBudgie/budgie-desktop/issues/749
+    "-Dfor-wayland=true"
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
