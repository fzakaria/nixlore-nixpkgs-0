From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] kdePackages.kio-extras: add darwin support
Date: Sat, 08 Aug 2026 20:22:32 +0000
Message-ID: <550592.patch.d151ae5788b4@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/d151ae5788b49ce5b49d1ef900d20e2ce2c7baf8
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kio-extras/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
index 70433f128e2e..537d6ba4aa4d 100644
--- a/pkgs/kde/gear/kio-extras/default.nix
+++ b/pkgs/kde/gear/kio-extras/default.nix
@@ -15,6 +15,8 @@
   libappimage,
   libxcursor,
   kio,
+  lib,
+  stdenv,
 }:
 mkKdeDerivation {
   pname = "kio-extras";
@@ -33,15 +35,21 @@ mkKdeDerivation {
     libmtp
     libimobiledevice
     gperf
-    libtirpc
     openexr
     taglib
+  ]
+  ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
     libappimage
+    libtirpc
     libxcursor
   ];
 
   postInstall = ''
-    substituteInPlace $out/share/dbus-1/services/org.kde.kmtpd5.service \
-      --replace-fail Exec=$out/libexec/kf6/kiod6 Exec=${kio}/libexec/kf6/kiod6
+    if [ -f $out/share/dbus-1/services/org.kde.kmtpd5.service ]; then
+      substituteInPlace $out/share/dbus-1/services/org.kde.kmtpd5.service \
+        --replace-fail Exec=$out/libexec/kf6/kiod6 Exec=${kio}/libexec/kf6/kiod6
+    fi
   '';
+
+  meta.platforms = lib.platforms.unix;
 }
