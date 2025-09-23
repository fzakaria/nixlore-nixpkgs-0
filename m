From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anyk: remove custom OpenJDK which is no longer needed
Date: Tue, 23 Sep 2025 04:09:43 +0000
Message-ID: <445405.patch.7c398f7e4db7@nixpkgs.nixlore.dev>
In-Reply-To: <445405@nixpkgs.nixlore.dev>
References: <445405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445405/commits/7c398f7e4db776ae57ebb0c670bd10c25a0abde4
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyk/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/an/anyk/package.nix b/pkgs/by-name/an/anyk/package.nix
index 2e2dadadec1d..4ed70c437a4d 100644
--- a/pkgs/by-name/an/anyk/package.nix
+++ b/pkgs/by-name/an/anyk/package.nix
@@ -26,12 +26,6 @@ let
     stripRoot = false;
   };
 
-  # ÁNYK needs JavaFX for the Ügyfélkapu login webview.
-  jdkWithFX = openjdk.override {
-    enableJavaFX = true;
-    openjfx_jdk = openjfx.override { withWebKit = true; };
-  };
-
   extraClasspath = [
     # ÁNYK uses some SOAP stuff that's not shipped with OpenJDK any more.
     # We don't really want to use openjdk8 because it's unusable on HiDPI
@@ -91,7 +85,7 @@ let
       SCALING_PROP="-Dsun.java2d.uiScale=''${WINDOW_SCALING_FACTOR}"
     fi
     # ÁNYK crashes with NullPointerException with the GTK look and feel so use the cross-platform one.
-    exec ${jdkWithFX}/bin/java -Dswing.systemlaf=javax.swing.plaf.metal.MetalLookAndFeel $SCALING_PROP "$@"
+    exec ${openjdk}/bin/java -Dswing.systemlaf=javax.swing.plaf.metal.MetalLookAndFeel $SCALING_PROP "$@"
   '';
 in
 stdenv.mkDerivation {
