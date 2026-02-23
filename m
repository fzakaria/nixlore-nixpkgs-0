From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lomiri.lomiri-telephony-service: Disable tests where libnotify 0.8.8 aborts
Date: Mon, 23 Feb 2026 21:51:49 +0000
Message-ID: <493457.patch.9ac0afd956a1@nixpkgs.nixlore.dev>
In-Reply-To: <493457@nixpkgs.nixlore.dev>
References: <493457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493457/commits/9ac0afd956a1d27758f0e1dc4e2ea20011e97f2d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri-telephony-service/default.nix      | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix b/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix
index 0c387ce96abb..6675c88c140b 100644
--- a/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix
@@ -8,6 +8,7 @@
   ayatana-indicator-messages,
   bash,
   cmake,
+  ctestCheckHook,
   dbus,
   dbus-glib,
   dbus-test-runner,
@@ -111,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    ctestCheckHook
     dbus-test-runner
     dconf
     gnome-keyring
@@ -124,27 +126,6 @@ stdenv.mkDerivation (finalAttrs: {
     # These rely on libphonenumber reformatting inputs to certain results
     # Seem to be broken for a small amount of numbers, maybe libphonenumber version change?
     (lib.cmakeBool "SKIP_QML_TESTS" true)
-    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (
-      lib.concatStringsSep ";" [
-        # Exclude tests
-        "-E"
-        (lib.strings.escapeShellArg "(${
-          lib.concatStringsSep "|" [
-            # Flaky, randomly failing to launch properly & stuck until test timeout
-            # https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/issues/70
-            "^HandlerTest"
-            "^OfonoAccountEntryTest"
-            "^TelepathyHelperSetupTest"
-            "^AuthHandlerTest"
-            "^ChatManagerTest"
-            "^AccountEntryTest"
-            "^AccountEntryFactoryTest"
-            "^PresenceRequestTest"
-            "^CallEntryTest"
-          ]
-        })")
-      ]
-    ))
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
@@ -158,6 +139,25 @@ stdenv.mkDerivation (finalAttrs: {
   # Starts & talks to D-Bus services, breaks with parallelism
   enableParallelChecking = false;
 
+  disabledTests = [
+    # Flaky, randomly failing to launch properly & stuck until test timeout
+    # https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/issues/70
+    "AccountEntryTest"
+    "AccountEntryFactoryTest"
+    "AuthHandlerTest"
+    "CallEntryTest"
+    "ChatManagerTest"
+    "HandlerTest"
+    "OfonoAccountEntryTest"
+    "PresenceRequestTest"
+    "TelepathyHelperSetupTest"
+
+    # Failing most of the time since libnotify 0.8.8
+    # https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/issues/75
+    "ApproverTest"
+    "MessagingMenuTest"
+  ];
+
   preCheck = ''
     export QT_QPA_PLATFORM=minimal
     export QT_PLUGIN_PATH=${
