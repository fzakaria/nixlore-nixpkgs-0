From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testdisk: move to pkgs/by-name
Date: Fri, 11 Sep 2026 08:44:35 +0000
Message-ID: <562213.patch.44494d46f30e@nixpkgs.nixlore.dev>
In-Reply-To: <562213@nixpkgs.nixlore.dev>
References: <562213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562213/commits/44494d46f30e81e8078903db13d349eb82c2f7c4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testdisk/package.nix   | 91 ++++++++++++++++++++++++
 pkgs/tools/system/testdisk/default.nix | 96 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 91 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/te/testdisk/package.nix
 delete mode 100644 pkgs/tools/system/testdisk/default.nix

diff --git a/pkgs/by-name/te/testdisk/package.nix b/pkgs/by-name/te/testdisk/package.nix
new file mode 100644
index 000000000000..c3a1d5f0446e
--- /dev/null
+++ b/pkgs/by-name/te/testdisk/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+  libuuid,
+  pkg-config,
+  libjpeg,
+  zlib,
+  libewf-legacy,
+  enableNtfs ? !stdenv.hostPlatform.isDarwin,
+  ntfs3g ? null,
+  enableExtFs ? !stdenv.hostPlatform.isDarwin,
+  e2fsprogs ? null,
+  enableQt ? false,
+  qt5,
+  libsForQt5,
+}:
+
+assert enableNtfs -> ntfs3g != null;
+assert enableExtFs -> e2fsprogs != null;
+
+stdenv.mkDerivation rec {
+  pname = "testdisk";
+  version = "7.2";
+  src = fetchurl {
+    url = "https://www.cgsecurity.org/testdisk-${version}.tar.bz2";
+    hash = "sha256-+DQ74gy0ABxdkaLjvNkYOY8Arm2DEIlKWp8v64E8KD8=";
+  };
+
+  postPatch = ''
+    substituteInPlace linux/qphotorec.desktop \
+      --replace "/usr" "$out"
+  '';
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    ncurses
+    libuuid
+    libjpeg
+    zlib
+    libewf-legacy
+  ]
+  ++ lib.optional enableNtfs ntfs3g
+  ++ lib.optional enableExtFs e2fsprogs
+  ++ lib.optionals enableQt [
+    qt5.qtbase
+    qt5.qttools
+    libsForQt5.qwt
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optional enableQt qt5.wrapQtAppsHook;
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-unused";
+
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
+  meta = {
+    homepage = "https://www.cgsecurity.org/wiki/Main_Page";
+    downloadPage = "https://www.cgsecurity.org/wiki/TestDisk_Download";
+    description = "Data recovery utilities";
+    longDescription = ''
+      TestDisk is a powerful free data recovery software. It was primarily
+      designed to help recover lost partitions and/or make non-booting disks
+      bootable again when these symptoms are caused by faulty software: certain
+      types of viruses or human error (such as accidentally deleting a
+      Partition Table).
+
+      PhotoRec is a file data recovery software designed to recover lost files
+      including video, documents and archives from hard disks, CD-ROMs, and
+      lost pictures (thus the Photo Recovery name) from digital camera memory.
+      PhotoRec ignores the file system and goes after the underlying data, so
+      it will still work even if your media's file system has been severely
+      damaged or reformatted.
+    '';
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      fgaz
+      ryand56
+    ];
+  };
+}
diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
deleted file mode 100644
index 30734556c010..000000000000
--- a/pkgs/tools/system/testdisk/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ncurses,
-  libuuid,
-  pkg-config,
-  wrapQtAppsHook,
-  libjpeg,
-  zlib,
-  libewf-legacy,
-  enableNtfs ? !stdenv.hostPlatform.isDarwin,
-  ntfs3g ? null,
-  enableExtFs ? !stdenv.hostPlatform.isDarwin,
-  e2fsprogs ? null,
-  enableQt ? false,
-  qtbase ? null,
-  qttools ? null,
-  qwt ? null,
-}:
-
-assert enableNtfs -> ntfs3g != null;
-assert enableExtFs -> e2fsprogs != null;
-assert enableQt -> qtbase != null;
-assert enableQt -> qttools != null;
-assert enableQt -> qwt != null;
-
-stdenv.mkDerivation rec {
-  pname = "testdisk";
-  version = "7.2";
-  src = fetchurl {
-    url = "https://www.cgsecurity.org/testdisk-${version}.tar.bz2";
-    hash = "sha256-+DQ74gy0ABxdkaLjvNkYOY8Arm2DEIlKWp8v64E8KD8=";
-  };
-
-  postPatch = ''
-    substituteInPlace linux/qphotorec.desktop \
-      --replace "/usr" "$out"
-  '';
-
-  enableParallelBuilding = true;
-
-  buildInputs = [
-    ncurses
-    libuuid
-    libjpeg
-    zlib
-    libewf-legacy
-  ]
-  ++ lib.optional enableNtfs ntfs3g
-  ++ lib.optional enableExtFs e2fsprogs
-  ++ lib.optionals enableQt [
-    qtbase
-    qttools
-    qwt
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ lib.optional enableQt wrapQtAppsHook;
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-unused";
-
-  outputs = [
-    "out"
-    "man"
-    "doc"
-  ];
-
-  meta = {
-    homepage = "https://www.cgsecurity.org/wiki/Main_Page";
-    downloadPage = "https://www.cgsecurity.org/wiki/TestDisk_Download";
-    description = "Data recovery utilities";
-    longDescription = ''
-      TestDisk is a powerful free data recovery software. It was primarily
-      designed to help recover lost partitions and/or make non-booting disks
-      bootable again when these symptoms are caused by faulty software: certain
-      types of viruses or human error (such as accidentally deleting a
-      Partition Table).
-
-      PhotoRec is a file data recovery software designed to recover lost files
-      including video, documents and archives from hard disks, CD-ROMs, and
-      lost pictures (thus the Photo Recovery name) from digital camera memory.
-      PhotoRec ignores the file system and goes after the underlying data, so
-      it will still work even if your media's file system has been severely
-      damaged or reformatted.
-    '';
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      fgaz
-      ryand56
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6aa45df9de36..647a498899bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2957,8 +2957,6 @@ with pkgs;
     callPackage ../development/tools/continuous-integration/woodpecker/server.nix
       { };
 
-  testdisk = libsForQt5.callPackage ../tools/system/testdisk { };
-
   testdisk-qt = testdisk.override { enableQt = true; };
 
   tweet-hs = haskell.lib.compose.justStaticExecutables haskellPackages.tweet-hs;
