From: "Jonas Drotleff" <jonas.drotleff@3j14.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipass: Fix Qt 6.12 build failure
Date: Tue, 20 Oct 2026 20:18:20 +0000
Message-ID: <576531.patch.3febce17ce6c@nixpkgs.nixlore.dev>
In-Reply-To: <576531@nixpkgs.nixlore.dev>
References: <576531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576531/commits/3febce17ce6ccfd1c46469c1b3946f10cddebeb8
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt 6.12 dropped the
'QTEST_DISABLE_KEYPAD_NAVIGATION' macro as keypad
support is disabled since Qt 6.0. This commit
adds a patch that removes the macro usage from
ChiPass' test cases.

The relevant commit in Qt is
https://github.com/qt/qtbase/commit/ebec7df5b64c2e21474b027cb9a9db29f5dba190

This issue has been fixed upstream in
https://codeberg.org/ChiPass/ChiPass/commit/14d18c6efb6732f08aabf827dd068ccc0d2e2858
and is expected to be resolved in the next version
of ChiPass.
---
 .../chipass/0001-fix_qt6_keypad_removal.patch | 36 +++++++++++++++++++
 pkgs/by-name/ch/chipass/package.nix           |  7 ++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ch/chipass/0001-fix_qt6_keypad_removal.patch

diff --git a/pkgs/by-name/ch/chipass/0001-fix_qt6_keypad_removal.patch b/pkgs/by-name/ch/chipass/0001-fix_qt6_keypad_removal.patch
new file mode 100644
index 000000000000..d5dba2daa220
--- /dev/null
+++ b/pkgs/by-name/ch/chipass/0001-fix_qt6_keypad_removal.patch
@@ -0,0 +1,36 @@
+diff --git a/tests/gui/TestGui.cpp b/tests/gui/TestGui.cpp
+index 4c7fabcb..0f0c5b5f 100644
+--- a/tests/gui/TestGui.cpp
++++ b/tests/gui/TestGui.cpp
+@@ -76,7 +76,6 @@ int main(int argc, char* argv[])
+     app.setApplicationVersion(CHIPASS_VERSION);
+     app.setQuitOnLastWindowClosed(false);
+     app.setAttribute(Qt::AA_Use96Dpi, true);
+-    QTEST_DISABLE_KEYPAD_NAVIGATION
+     TestGui tc;
+     QTEST_SET_MAIN_SOURCE_PATH
+     return QTest::qExec(&tc, argc, argv);
+diff --git a/tests/gui/TestGuiBrowser.cpp b/tests/gui/TestGuiBrowser.cpp
+index 148d8de5..09ddf69b 100644
+--- a/tests/gui/TestGuiBrowser.cpp
++++ b/tests/gui/TestGuiBrowser.cpp
+@@ -48,7 +48,6 @@ int main(int argc, char* argv[])
+     app.setApplicationVersion(CHIPASS_VERSION);
+     app.setQuitOnLastWindowClosed(false);
+     app.setAttribute(Qt::AA_Use96Dpi, true);
+-    QTEST_DISABLE_KEYPAD_NAVIGATION
+     TestGuiBrowser tc;
+     QTEST_SET_MAIN_SOURCE_PATH
+     return QTest::qExec(&tc, argc, argv);
+diff --git a/tests/gui/TestGuiFdoSecrets.cpp b/tests/gui/TestGuiFdoSecrets.cpp
+index 82da0f69..e3266141 100644
+--- a/tests/gui/TestGuiFdoSecrets.cpp
++++ b/tests/gui/TestGuiFdoSecrets.cpp
+@@ -54,7 +54,6 @@ int main(int argc, char* argv[])
+     app.setApplicationVersion(CHIPASS_VERSION);
+     app.setQuitOnLastWindowClosed(false);
+     app.setAttribute(Qt::AA_Use96Dpi, true);
+-    QTEST_DISABLE_KEYPAD_NAVIGATION
+     TestGuiFdoSecrets tc;
+     QTEST_SET_MAIN_SOURCE_PATH
+     return QTest::qExec(&tc, argc, argv);
diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
index aa428b7f09c9..77a891a1f838 100644
--- a/pkgs/by-name/ch/chipass/package.nix
+++ b/pkgs/by-name/ch/chipass/package.nix
@@ -55,6 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  # Fixes removal of 'QTEST_DISABLE_KEYPAD_NAVIGATION' in Qt 6.12.
+  # Fixed upstream in https://codeberg.org/ChiPass/ChiPass/pulls/247
+  # Remove on next version bump.
+  patches = [
+    ./0001-fix_qt6_keypad_removal.patch
+  ];
+
   # Upstream develops against a build of PCSC from Xcode.
   # The types are incompatible with nixpkgs pcsclite.
   # https://github.com/NixOS/nixpkgs/issues/520227
