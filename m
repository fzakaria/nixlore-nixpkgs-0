From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipass: 2026.09.0 -> 2026.11.2
Date: Thu, 03 Dec 2026 17:47:09 +0000
Message-ID: <597139.patch.9da79a5c9b4c@nixpkgs.nixlore.dev>
In-Reply-To: <597139@nixpkgs.nixlore.dev>
References: <597139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597139/commits/9da79a5c9b4c12603821e09dc9c9ddb6fa6d61a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c1c359941378eb48bcfb3e365ee1a80ca49ec02)
---
 .../chipass/0001-fix_qt6_keypad_removal.patch | 36 -------------------
 pkgs/by-name/ch/chipass/package.nix           | 25 ++-----------
 2 files changed, 2 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/ch/chipass/0001-fix_qt6_keypad_removal.patch

diff --git a/pkgs/by-name/ch/chipass/0001-fix_qt6_keypad_removal.patch b/pkgs/by-name/ch/chipass/0001-fix_qt6_keypad_removal.patch
deleted file mode 100644
index d5dba2daa220..000000000000
--- a/pkgs/by-name/ch/chipass/0001-fix_qt6_keypad_removal.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/tests/gui/TestGui.cpp b/tests/gui/TestGui.cpp
-index 4c7fabcb..0f0c5b5f 100644
---- a/tests/gui/TestGui.cpp
-+++ b/tests/gui/TestGui.cpp
-@@ -76,7 +76,6 @@ int main(int argc, char* argv[])
-     app.setApplicationVersion(CHIPASS_VERSION);
-     app.setQuitOnLastWindowClosed(false);
-     app.setAttribute(Qt::AA_Use96Dpi, true);
--    QTEST_DISABLE_KEYPAD_NAVIGATION
-     TestGui tc;
-     QTEST_SET_MAIN_SOURCE_PATH
-     return QTest::qExec(&tc, argc, argv);
-diff --git a/tests/gui/TestGuiBrowser.cpp b/tests/gui/TestGuiBrowser.cpp
-index 148d8de5..09ddf69b 100644
---- a/tests/gui/TestGuiBrowser.cpp
-+++ b/tests/gui/TestGuiBrowser.cpp
-@@ -48,7 +48,6 @@ int main(int argc, char* argv[])
-     app.setApplicationVersion(CHIPASS_VERSION);
-     app.setQuitOnLastWindowClosed(false);
-     app.setAttribute(Qt::AA_Use96Dpi, true);
--    QTEST_DISABLE_KEYPAD_NAVIGATION
-     TestGuiBrowser tc;
-     QTEST_SET_MAIN_SOURCE_PATH
-     return QTest::qExec(&tc, argc, argv);
-diff --git a/tests/gui/TestGuiFdoSecrets.cpp b/tests/gui/TestGuiFdoSecrets.cpp
-index 82da0f69..e3266141 100644
---- a/tests/gui/TestGuiFdoSecrets.cpp
-+++ b/tests/gui/TestGuiFdoSecrets.cpp
-@@ -54,7 +54,6 @@ int main(int argc, char* argv[])
-     app.setApplicationVersion(CHIPASS_VERSION);
-     app.setQuitOnLastWindowClosed(false);
-     app.setAttribute(Qt::AA_Use96Dpi, true);
--    QTEST_DISABLE_KEYPAD_NAVIGATION
-     TestGuiFdoSecrets tc;
-     QTEST_SET_MAIN_SOURCE_PATH
-     return QTest::qExec(&tc, argc, argv);
diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
index c221007624d9..e6460a58b9b9 100644
--- a/pkgs/by-name/ch/chipass/package.nix
+++ b/pkgs/by-name/ch/chipass/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromCodeberg,
-  fetchpatch,
 
   appstream,
   asciidoctor,
@@ -36,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chipass";
-  version = "2026.09.0";
+  version = "2026.11.2";
 
   src = fetchFromCodeberg {
     owner = "ChiPass";
     repo = "ChiPass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6nA7NziEgiQolhx5cGdyZZTJ5JcKWz9WQOiJ3JiZ6UQ=";
+    hash = "sha256-eyUoYz/DCCNoCkOAzitgcJMndb/06/jsl0Gu0SOlrnQ=";
   };
 
   strictDeps = true;
@@ -56,26 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
-  # Fixes removal of 'QTEST_DISABLE_KEYPAD_NAVIGATION' in Qt 6.12.
-  # Fixed upstream in https://codeberg.org/ChiPass/ChiPass/pulls/247
-  # Remove on next version bump.
-  patches = [
-    ./0001-fix_qt6_keypad_removal.patch
-    # Botan 3.14 randomizes ECDSA signatures by default, which breaks
-    # TestPasskeys' hardcoded signatures; request RFC 6979 signatures again.
-    # Backported from main, remove on next version bump.
-    (fetchpatch {
-      name = "botan-3.14-deterministic-ecdsa.patch";
-      url = "https://codeberg.org/ChiPass/ChiPass/commit/61e8d48334e9f840ea49737b58417fe1f273d8da.patch";
-      hash = "sha256-+gPXFxBPOB3Xb1yhoO6fz3T1wwBniNQ/6cC8ZT7XT6A=";
-    })
-    (fetchpatch {
-      name = "botan-3.14-deterministic-ecdsa-format.patch";
-      url = "https://codeberg.org/ChiPass/ChiPass/commit/387a12b979377cc42a708a3364f349021e06def2.patch";
-      hash = "sha256-5/2HrgO/wF9btdx9mkcCXtfGDQPmiXfCue5MtFMcSNc=";
-    })
-  ];
-
   # Upstream develops against a build of PCSC from Xcode.
   # The types are incompatible with nixpkgs pcsclite.
   # https://github.com/NixOS/nixpkgs/issues/520227
