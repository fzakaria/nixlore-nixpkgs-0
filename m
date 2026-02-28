From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zeal:_0.7.2_=E2=86=92_0.8.0?=
Date: Sat, 28 Feb 2026 13:27:00 +0000
Message-ID: <495202.patch.cf99113a9cf7@nixpkgs.nixlore.dev>
In-Reply-To: <495202@nixpkgs.nixlore.dev>
References: <495202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495202/commits/cf99113a9cf734db3da5091e7b5e47d116fe9882
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeal/package.nix  |  8 +++-----
 pkgs/by-name/ze/zeal/qt6_10.patch | 34 -------------------------------
 2 files changed, 3 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zeal/qt6_10.patch

diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index 5a751dced519..fd4a94ab4185 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -14,17 +14,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zeal";
-  version = "0.7.2";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "zealdocs";
     repo = "zeal";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-9tlo7+namWNWrWVQNqaOvtK4NQIdb0p8qvFrrbUamOo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-13BscKZU/wzjstEQ8ffTGFJaDXO+p8IxNqNsyoEjQUc=";
   };
 
-  patches = [ ./qt6_10.patch ];
-
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
diff --git a/pkgs/by-name/ze/zeal/qt6_10.patch b/pkgs/by-name/ze/zeal/qt6_10.patch
deleted file mode 100644
index 574c063a3b75..000000000000
--- a/pkgs/by-name/ze/zeal/qt6_10.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/src/libs/ui/docsetsdialog.cpp b/src/libs/ui/docsetsdialog.cpp
-index 8c9fe63..5c73480 100644
---- a/src/libs/ui/docsetsdialog.cpp
-+++ b/src/libs/ui/docsetsdialog.cpp
-@@ -360,7 +360,7 @@ void DocsetsDialog::downloadCompleted()
-         QTemporaryFile *tmpFile = m_tmpFiles[docsetName];
-         if (!tmpFile) {
-             tmpFile = new QTemporaryFile(QStringLiteral("%1/%2.XXXXXX.tmp").arg(Core::Application::cacheLocation(), docsetName), this);
--            tmpFile->open();
-+            (void)tmpFile->open();
-             m_tmpFiles.insert(docsetName, tmpFile);
-         }
- 
-@@ -403,7 +403,7 @@ void DocsetsDialog::downloadProgress(qint64 received, qint64 total)
-         QTemporaryFile *tmpFile = m_tmpFiles[docsetName];
-         if (!tmpFile) {
-             tmpFile = new QTemporaryFile(QStringLiteral("%1/%2.XXXXXX.tmp").arg(Core::Application::cacheLocation(), docsetName), this);
--            tmpFile->open();
-+            (void)tmpFile->open();
-             m_tmpFiles.insert(docsetName, tmpFile);
-         }
- 
-diff --git a/src/libs/ui/qxtglobalshortcut/CMakeLists.txt b/src/libs/ui/qxtglobalshortcut/CMakeLists.txt
-index 476c2f5..f49da88 100644
---- a/src/libs/ui/qxtglobalshortcut/CMakeLists.txt
-+++ b/src/libs/ui/qxtglobalshortcut/CMakeLists.txt
-@@ -42,6 +42,7 @@ elseif(UNIX AND X11_FOUND)
-         find_package(Qt5 COMPONENTS X11Extras REQUIRED)
-         target_link_libraries(QxtGlobalShortcut Qt5::X11Extras)
-     else()
-+        find_package(Qt6 REQUIRED COMPONENTS GuiPrivate)
-         target_link_libraries(QxtGlobalShortcut Qt${QT_VERSION_MAJOR}::GuiPrivate)
-     endif()
- 
