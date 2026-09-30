From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-mediaplayer-app: Fix tests on slow hardware
Date: Wed, 30 Sep 2026 21:36:42 +0000
Message-ID: <568789.patch.8423b8b399af@nixpkgs.nixlore.dev>
In-Reply-To: <568789@nixpkgs.nixlore.dev>
References: <568789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568789/commits/8423b8b399afcce063cbbea267e00440f73d98f2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand *why* this even worked before... Maybe QtMultimedia does something asynchronously to find GST stuff without
its own plugins?

This did reliably fail on a 2005 Apple Power Mac G5 though:

QSYSTEM: qmltestrunner::Date tests::test_pause_button() qml: AbstractPlayer: 5:The QMediaPlayer object does not have a valid service
FAIL!  : qmltestrunner::Date tests::test_pause_button() property controlsActive
   Actual   (): false
   Expected (): true
   Loc: [/build/source/tests/unittest/tst_video_player.qml(141)]
QWARN  : qmltestrunner::Date tests::test_play_after_pause() defaultServiceProvider::requestService(): no service found for - "org.qt-project.qt.mediaplayer"

And ensuring that the QtMultimedia plugins are available during the checkPhase via QT_PLUGIN_PATH does fix the warnings & makes the test pass.
---
 .../lomiri/applications/lomiri-mediaplayer-app/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
index 8cd7cc9e6600..7645169b1cb9 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
@@ -88,7 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
         list: suffix: lib.strings.concatMapStringsSep ":" (drv: "${lib.getBin drv}/${suffix}") list;
     in
     ''
-      export QT_PLUGIN_PATH=${listToQtVar [ qtbase ] qtbase.qtPluginPrefix}
+      export QT_PLUGIN_PATH=${
+        listToQtVar [
+          qtbase
+          qtmultimedia
+        ] qtbase.qtPluginPrefix
+      }
       export QML2_IMPORT_PATH=${
         listToQtVar [
           lomiri-ui-toolkit
