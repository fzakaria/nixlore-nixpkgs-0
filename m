From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] gittyup: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:12 +0000
Message-ID: <456661.patch.64fe5d3cd03d@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/64fe5d3cd03d0fe66a2eac54cdc371acd0bcacc2
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...rect-order-of-argument-to-calloc-345.patch | 25 ------
 .../version-management/gittyup/default.nix    | 89 -------------------
 ...rect-order-of-argument-to-calloc-345.patch | 25 ++++++
 pkgs/by-name/gi/gittyup/package.nix           | 87 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 112 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gittyup/0001-Fix-incorrect-order-of-argument-to-calloc-345.patch
 delete mode 100644 pkgs/applications/version-management/gittyup/default.nix
 create mode 100644 pkgs/by-name/gi/gittyup/0001-Fix-incorrect-order-of-argument-to-calloc-345.patch
 create mode 100644 pkgs/by-name/gi/gittyup/package.nix

diff --git a/pkgs/applications/version-management/gittyup/0001-Fix-incorrect-order-of-argument-to-calloc-345.patch b/pkgs/applications/version-management/gittyup/0001-Fix-incorrect-order-of-argument-to-calloc-345.patch
deleted file mode 100644
index 58431871e7e4..000000000000
--- a/pkgs/applications/version-management/gittyup/0001-Fix-incorrect-order-of-argument-to-calloc-345.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 687b5424128fd637555be4a0d18c72c4e870bd6f Mon Sep 17 00:00:00 2001
-From: Alfie <30699769+AHSauge@users.noreply.github.com>
-Date: Sat, 11 May 2024 13:11:08 +0200
-Subject: [PATCH] Fix incorrect order of argument to calloc (#345)
-
----
- src/zip.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/zip.c b/src/zip.c
-index b14f9e3..a7e5ef8 100644
---- a/test/dep/zip/src/zip.c
-+++ b/test/dep/zip/src/zip.c
-@@ -1874,7 +1874,7 @@ ssize_t zip_stream_copy(struct zip_t *zip, void **buf, size_t *bufsize) {
-     *bufsize = n;
-   }
- 
--  *buf = calloc(sizeof(unsigned char), n);
-+  *buf = calloc(n, sizeof(unsigned char));
-   memcpy(*buf, zip->archive.m_pState->m_pMem, n);
- 
-   return (ssize_t)n;
--- 
-2.47.0
-
diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
deleted file mode 100644
index 25e65657ce8d..000000000000
--- a/pkgs/applications/version-management/gittyup/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  cmark,
-  git,
-  libssh2,
-  lua5_4,
-  hunspell,
-  ninja,
-  openssl,
-  pkg-config,
-  qtbase,
-  qttools,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gittyup";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "Murmele";
-    repo = "Gittyup";
-    rev = "gittyup_v${version}";
-    hash = "sha256-anyjHSF0ZCBJTuqNdH49iwngt3zeJZat5XGDsKbiwPE=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # Fix GCC 14 build error (remove for next update)
-    # https://github.com/Murmele/Gittyup/pull/759
-    ./0001-Fix-incorrect-order-of-argument-to-calloc-345.patch
-  ];
-
-  cmakeFlags =
-    let
-      inherit (lib) cmakeBool;
-    in
-    [
-      (cmakeBool "BUILD_SHARED_LIBS" false)
-      (cmakeBool "USE_SYSTEM_CMARK" true)
-      (cmakeBool "USE_SYSTEM_GIT" true)
-      (cmakeBool "USE_SYSTEM_HUNSPELL" true)
-      # upstream uses its own fork of libgit2 as of 1.2.2, however this may change in the future
-      # (cmakeBool "USE_SYSTEM_LIBGIT2" true)
-      (cmakeBool "USE_SYSTEM_LIBSSH2" true)
-      (cmakeBool "USE_SYSTEM_LUA" true)
-      (cmakeBool "USE_SYSTEM_OPENSSL" true)
-      (cmakeBool "ENABLE_UPDATE_OVER_GUI" false)
-    ];
-
-  nativeBuildInputs = [
-    cmake
-    cmark
-    ninja
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    cmark
-    git
-    hunspell
-    libssh2
-    lua5_4
-    openssl
-    qtbase
-    qttools
-  ];
-
-  postInstall = ''
-    # Those are not program libs, just some Qt5 libs that the build system leaks for some reason
-    rm -rf $out/{include,lib}
-  '';
-
-  meta = with lib; {
-    description = "Graphical Git client designed to help you understand and manage your source code history";
-    homepage = "https://murmele.github.io/Gittyup";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [
-      fliegendewurst
-      phijor
-    ];
-    platforms = platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/by-name/gi/gittyup/0001-Fix-incorrect-order-of-argument-to-calloc-345.patch b/pkgs/by-name/gi/gittyup/0001-Fix-incorrect-order-of-argument-to-calloc-345.patch
new file mode 100644
index 000000000000..58431871e7e4
--- /dev/null
+++ b/pkgs/by-name/gi/gittyup/0001-Fix-incorrect-order-of-argument-to-calloc-345.patch
@@ -0,0 +1,25 @@
+From 687b5424128fd637555be4a0d18c72c4e870bd6f Mon Sep 17 00:00:00 2001
+From: Alfie <30699769+AHSauge@users.noreply.github.com>
+Date: Sat, 11 May 2024 13:11:08 +0200
+Subject: [PATCH] Fix incorrect order of argument to calloc (#345)
+
+---
+ src/zip.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/zip.c b/src/zip.c
+index b14f9e3..a7e5ef8 100644
+--- a/test/dep/zip/src/zip.c
++++ b/test/dep/zip/src/zip.c
+@@ -1874,7 +1874,7 @@ ssize_t zip_stream_copy(struct zip_t *zip, void **buf, size_t *bufsize) {
+     *bufsize = n;
+   }
+ 
+-  *buf = calloc(sizeof(unsigned char), n);
++  *buf = calloc(n, sizeof(unsigned char));
+   memcpy(*buf, zip->archive.m_pState->m_pMem, n);
+ 
+   return (ssize_t)n;
+-- 
+2.47.0
+
diff --git a/pkgs/by-name/gi/gittyup/package.nix b/pkgs/by-name/gi/gittyup/package.nix
new file mode 100644
index 000000000000..0f125293276b
--- /dev/null
+++ b/pkgs/by-name/gi/gittyup/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  cmark,
+  git,
+  libssh2,
+  lua5_4,
+  hunspell,
+  ninja,
+  openssl,
+  pkg-config,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gittyup";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "Murmele";
+    repo = "Gittyup";
+    rev = "gittyup_v${version}";
+    hash = "sha256-anyjHSF0ZCBJTuqNdH49iwngt3zeJZat5XGDsKbiwPE=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Fix GCC 14 build error (remove for next update)
+    # https://github.com/Murmele/Gittyup/pull/759
+    ./0001-Fix-incorrect-order-of-argument-to-calloc-345.patch
+  ];
+
+  cmakeFlags =
+    let
+      inherit (lib) cmakeBool;
+    in
+    [
+      (cmakeBool "BUILD_SHARED_LIBS" false)
+      (cmakeBool "USE_SYSTEM_CMARK" true)
+      (cmakeBool "USE_SYSTEM_GIT" true)
+      (cmakeBool "USE_SYSTEM_HUNSPELL" true)
+      # upstream uses its own fork of libgit2 as of 1.2.2, however this may change in the future
+      # (cmakeBool "USE_SYSTEM_LIBGIT2" true)
+      (cmakeBool "USE_SYSTEM_LIBSSH2" true)
+      (cmakeBool "USE_SYSTEM_LUA" true)
+      (cmakeBool "USE_SYSTEM_OPENSSL" true)
+      (cmakeBool "ENABLE_UPDATE_OVER_GUI" false)
+    ];
+
+  nativeBuildInputs = [
+    cmake
+    cmark
+    ninja
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    cmark
+    git
+    hunspell
+    libssh2
+    lua5_4
+    openssl
+    libsForQt5.qtbase
+    libsForQt5.qttools
+  ];
+
+  postInstall = ''
+    # Those are not program libs, just some Qt5 libs that the build system leaks for some reason
+    rm -rf $out/{include,lib}
+  '';
+
+  meta = with lib; {
+    description = "Graphical Git client designed to help you understand and manage your source code history";
+    homepage = "https://murmele.github.io/Gittyup";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [
+      fliegendewurst
+      phijor
+    ];
+    platforms = platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f035f5a359f2..0ee5969112b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1246,8 +1246,6 @@ with pkgs;
 
   gitRepo = git-repo;
 
-  gittyup = libsForQt5.callPackage ../applications/version-management/gittyup { };
-
   merge-fmt = callPackage ../applications/version-management/merge-fmt {
     inherit (ocamlPackages)
       buildDunePackage
