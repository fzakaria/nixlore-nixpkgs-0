From: "aware70" <7832566+aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actiona: fix build for Qt 6.10
Date: Fri, 14 Nov 2025 14:39:33 +0000
Message-ID: <461599.patch.061f008e1a67@nixpkgs.nixlore.dev>
In-Reply-To: <461599@nixpkgs.nixlore.dev>
References: <461599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461599/commits/061f008e1a67b651416c71a27baa8250d71bf27a
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ac/actiona/fix-qt6-10-private-targets.diff      | 13 +++++++++++++
 pkgs/by-name/ac/actiona/package.nix                 |  6 +++++-
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ac/actiona/fix-qt6-10-private-targets.diff

diff --git a/pkgs/by-name/ac/actiona/fix-qt6-10-private-targets.diff b/pkgs/by-name/ac/actiona/fix-qt6-10-private-targets.diff
new file mode 100644
index 000000000000..476272f1b911
--- /dev/null
+++ b/pkgs/by-name/ac/actiona/fix-qt6-10-private-targets.diff
@@ -0,0 +1,13 @@
+diff --git a/actiontools/CMakeLists.txt b/actiontools/CMakeLists.txt
+index 94c809c4..eb3d7e8c 100644
+--- a/actiontools/CMakeLists.txt
++++ b/actiontools/CMakeLists.txt
+@@ -292,7 +292,7 @@ target_compile_definitions(${PROJECT} PRIVATE ACTIONTOOLS_LIBRARY)
+ setup_target(${PROJECT})
+ 
+ find_package(OpenCV REQUIRED core imgproc)
+-find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Widgets Qml REQUIRED)
++find_package(Qt6 ${ACT_MINIMUM_QT_VERSION} COMPONENTS Widgets Qml QmlPrivate REQUIRED)
+ 
+ ExternalProject_Add(external_qtjsapi
+     SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/3rdparty/qtjsapi
diff --git a/pkgs/by-name/ac/actiona/package.nix b/pkgs/by-name/ac/actiona/package.nix
index b1c68d2a4c00..b0013c50ecb7 100644
--- a/pkgs/by-name/ac/actiona/package.nix
+++ b/pkgs/by-name/ac/actiona/package.nix
@@ -28,7 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  patches = lib.optionals (!textToSpeechSupport) [
+  patches = [
+    # Meet Qt 6.10 requirement for explicit find_package of private targets
+    ./fix-qt6-10-private-targets.diff
+  ]
+  ++ lib.optionals (!textToSpeechSupport) [
     # Removes TTS support
     ./disable-tts.patch
   ];
