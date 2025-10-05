From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.teleports: Drop dependency on rlottie CMake config
Date: Sun, 05 Oct 2025 12:49:27 +0000
Message-ID: <448838.patch.0c64416e1510@nixpkgs.nixlore.dev>
In-Reply-To: <448838@nixpkgs.nixlore.dev>
References: <448838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448838/commits/0c64416e151010fee077362c3b2b77ce2bae6305
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rlottie itself doesn't seem to be used by anything in TELEports, it relies on rlottie-qml.

Still in buildInputs because rlottie-qml propagates a link against rlottie to its users. Prolly needs some cleanup of its CMake files...
---
 ...-Drop-explicit-dependency-on-rlottie.patch | 27 +++++++++++++++++++
 .../lomiri/applications/teleports/default.nix |  3 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/applications/teleports/1001-app-CMakeLists.txt-Drop-explicit-dependency-on-rlottie.patch

diff --git a/pkgs/desktops/lomiri/applications/teleports/1001-app-CMakeLists.txt-Drop-explicit-dependency-on-rlottie.patch b/pkgs/desktops/lomiri/applications/teleports/1001-app-CMakeLists.txt-Drop-explicit-dependency-on-rlottie.patch
new file mode 100644
index 000000000000..468612cb5c3a
--- /dev/null
+++ b/pkgs/desktops/lomiri/applications/teleports/1001-app-CMakeLists.txt-Drop-explicit-dependency-on-rlottie.patch
@@ -0,0 +1,27 @@
+From f9dfacc4b92faa7b60ae37489aa58520b4da95d7 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Sun, 5 Oct 2025 14:34:43 +0200
+Subject: [PATCH] app/CMakeLists.txt: Drop explicit dependency on rlottie
+
+- If rlottie is built via Meson instead of CMake, then there will be no CMake module to find here.
+- rlottie-qml already links against rlottie, and there is no direct usage of rlottie headers in this project,
+  so explicitly pulling it in shouldn't be necessary.
+---
+ app/CMakeLists.txt | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/app/CMakeLists.txt b/app/CMakeLists.txt
+index c1f0b85..7a59db5 100644
+--- a/app/CMakeLists.txt
++++ b/app/CMakeLists.txt
+@@ -1,7 +1,6 @@
+ find_package(Qt5 COMPONENTS Core Quick Multimedia REQUIRED)
+ 
+ find_package(QuickFlux REQUIRED)
+-find_package(rlottie REQUIRED)
+ find_package(rLottieQml REQUIRED)
+ 
+ #"qtdclient.cpp" "qtdthread.cpp" "qml.qrc"
+-- 
+2.51.0
+
diff --git a/pkgs/desktops/lomiri/applications/teleports/default.nix b/pkgs/desktops/lomiri/applications/teleports/default.nix
index ec02d9e1d093..fa5a9417819f 100644
--- a/pkgs/desktops/lomiri/applications/teleports/default.nix
+++ b/pkgs/desktops/lomiri/applications/teleports/default.nix
@@ -58,6 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/ubports/development/apps/teleports/-/commit/dd537c08453be9bfcdb2ee1eb692514c7e867e41.patch";
       hash = "sha256-zxxFvoj6jluGPCA9GQsxuYYweaSOVrkD01hZwCtq52U=";
     })
+
+    # Remove when https://gitlab.com/ubports/development/apps/teleports/-/merge_requests/586 merged & in release
+    ./1001-app-CMakeLists.txt-Drop-explicit-dependency-on-rlottie.patch
   ];
 
   postPatch = ''
