From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snort: 3.10.0.0 -> 3.12.2.0
Date: Sun, 06 Sep 2026 20:39:32 +0000
Message-ID: <560679.patch.7facf046959e@nixpkgs.nixlore.dev>
In-Reply-To: <560679@nixpkgs.nixlore.dev>
References: <560679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560679/commits/7facf046959e0231023a0b72a96b6f84ef4bf28e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...cmake-fix-pkg-config-path-for-libdir.patch | 47 -------------------
 pkgs/by-name/sn/snort/package.nix             |  7 +--
 2 files changed, 2 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/sn/snort/0001-cmake-fix-pkg-config-path-for-libdir.patch

diff --git a/pkgs/by-name/sn/snort/0001-cmake-fix-pkg-config-path-for-libdir.patch b/pkgs/by-name/sn/snort/0001-cmake-fix-pkg-config-path-for-libdir.patch
deleted file mode 100644
index 39cd1083239f..000000000000
--- a/pkgs/by-name/sn/snort/0001-cmake-fix-pkg-config-path-for-libdir.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-From a4dd3bf78fc8d4c22b40ddb4e91f525012703a5a Mon Sep 17 00:00:00 2001
-From: Brian McGillion <bmg.avoin@gmail.com>
-Date: Mon, 10 Feb 2025 23:31:47 +0400
-Subject: [PATCH] cmake: fix pkg-config path for libdir
-
-on systems that prefer absolute paths there is a mixing and matching of
-the relative and absolute paths that can result in the below creation of
-libdir having the prefix and the full path appended to it.
-
-** added to highlight
-
-``prefix=/nix/store/3npvhj5wfwhc0q42qwiinj64bzfb1vvz-snort-3.6.3.0
-exec_prefix=${prefix}
-bindir=${exec_prefix}/bin
-**libdir=${prefix}//nix/store/3npvhj5wfwhc0q42qwiinj64bzfb1vvz-snort-3.6.3.0/lib**
-includedir=${prefix}/include
-datarootdir=${prefix}/share
-datadir=${datarootdir}
-mandir=${datarootdir}/man
-infodir=${datarootdir}/info
-``
-
-In order to preserve backwards compatibility we will use the cmake
-fullpath option ${CMAKE_INSTALL_FULL_LIBDIR} in place of
-${prefix}/${CMAKE_INSTALL_LIBDIR} which will support both contexts.
-
-Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
----
- cmake/create_pkg_config.cmake | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/cmake/create_pkg_config.cmake b/cmake/create_pkg_config.cmake
-index 300350cbd..4ce8b16e6 100644
---- a/cmake/create_pkg_config.cmake
-+++ b/cmake/create_pkg_config.cmake
-@@ -5,7 +5,7 @@
- set(prefix "${CMAKE_INSTALL_PREFIX}")
- set(exec_prefix "\${prefix}")
- set(bindir "\${exec_prefix}/bin")
--set(libdir "\${prefix}/${CMAKE_INSTALL_LIBDIR}")
-+set(libdir "\${CMAKE_INSTALL_FULL_LIBDIR}")
- set(includedir "\${prefix}/include")
- set(datarootdir "\${prefix}/share")
- set(datadir "\${datarootdir}")
--- 
-2.47.2
-
diff --git a/pkgs/by-name/sn/snort/package.nix b/pkgs/by-name/sn/snort/package.nix
index 0306750bd294..00443e0cc83f 100644
--- a/pkgs/by-name/sn/snort/package.nix
+++ b/pkgs/by-name/sn/snort/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snort";
-  version = "3.10.0.0";
+  version = "3.12.2.0";
 
   src = fetchFromGitHub {
     owner = "snort3";
     repo = "snort3";
     tag = finalAttrs.version;
-    hash = "sha256-vxiZeJByZGS7rXtvPMgNjb94E/oju+mmEuzJ7tA+hE4=";
+    hash = "sha256-YxWIWR8E1bf8+xRFFasZqe284ecd0R922OXDJ2IclDA=";
   };
 
   nativeBuildInputs = [
@@ -49,9 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     xz
   ];
 
-  # Patch that is tracking upstream PR https://github.com/snort3/snort3/pull/399
-  patches = [ ./0001-cmake-fix-pkg-config-path-for-libdir.patch ];
-
   enableParallelBuilding = true;
 
   passthru.updateScript = nix-update-script { };
