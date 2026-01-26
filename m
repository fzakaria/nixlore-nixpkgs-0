From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] unetbootin: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:13 +0000
Message-ID: <483842.patch.27b5db0b8290@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/27b5db0b82904009e76f709f6cea3510720ae973
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/un/unetbootin/package.nix   | 88 +++++++++++++++++++++++
 pkgs/tools/cd-dvd/unetbootin/default.nix | 91 ------------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 88 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/by-name/un/unetbootin/package.nix
 delete mode 100644 pkgs/tools/cd-dvd/unetbootin/default.nix

diff --git a/pkgs/by-name/un/unetbootin/package.nix b/pkgs/by-name/un/unetbootin/package.nix
new file mode 100644
index 000000000000..f0179e7ec99c
--- /dev/null
+++ b/pkgs/by-name/un/unetbootin/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  coreutils,
+  fetchFromGitHub,
+  mtools,
+  p7zip,
+  qt5,
+  syslinux,
+  util-linux,
+  which,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "unetbootin";
+  version = "702";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-psX15XicPXAsd36BhuvK0G3GQS8hV/hazzO0HByCqV4=";
+  };
+
+  setSourceRoot = ''
+    sourceRoot=$(echo */src/unetbootin)
+  '';
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qttools
+    qt5.qmake
+  ];
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  # Lots of nice hard-coded paths...
+  postPatch = ''
+    substituteInPlace unetbootin.cpp \
+      --replace /bin/df             ${coreutils}/bin/df \
+      --replace /sbin/blkid         ${util-linux}/sbin/blkid \
+      --replace /sbin/fdisk         ${util-linux}/sbin/fdisk \
+      --replace /sbin/sfdisk        ${util-linux}/sbin/sfdisk \
+      --replace /usr/bin/syslinux   ${syslinux}/bin/syslinux \
+      --replace /usr/bin/extlinux   ${syslinux}/sbin/extlinux \
+      --replace /usr/share/syslinux ${syslinux}/share/syslinux
+
+    substituteInPlace main.cpp \
+      --replace /usr/share/unetbootin $out/share/unetbootin
+
+    substituteInPlace unetbootin.desktop \
+      --replace /usr/bin $out/bin
+  '';
+
+  preConfigure = ''
+    lupdate unetbootin.pro
+    lrelease unetbootin.pro
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin                unetbootin
+    install -Dm644 -t $out/share/unetbootin   unetbootin_*.qm
+    install -Dm644 -t $out/share/applications unetbootin.desktop
+
+    runHook postInstall
+  '';
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        mtools
+        p7zip
+        which
+      ]
+    }"
+    "--set QT_X11_NO_MITSHM 1"
+  ];
+
+  meta = {
+    description = "Tool to create bootable live USB drives from ISO images";
+    homepage = "https://unetbootin.github.io/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "unetbootin";
+  };
+}
diff --git a/pkgs/tools/cd-dvd/unetbootin/default.nix b/pkgs/tools/cd-dvd/unetbootin/default.nix
deleted file mode 100644
index c51e3b8a9df0..000000000000
--- a/pkgs/tools/cd-dvd/unetbootin/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  coreutils,
-  fetchFromGitHub,
-  mtools,
-  p7zip,
-  wrapQtAppsHook,
-  qtbase,
-  qttools,
-  qmake,
-  syslinux,
-  util-linux,
-  which,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "unetbootin";
-  version = "702";
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-psX15XicPXAsd36BhuvK0G3GQS8hV/hazzO0HByCqV4=";
-  };
-
-  setSourceRoot = ''
-    sourceRoot=$(echo */src/unetbootin)
-  '';
-
-  buildInputs = [
-    qtbase
-    qttools
-    qmake
-  ];
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
-  # Lots of nice hard-coded paths...
-  postPatch = ''
-    substituteInPlace unetbootin.cpp \
-      --replace /bin/df             ${coreutils}/bin/df \
-      --replace /sbin/blkid         ${util-linux}/sbin/blkid \
-      --replace /sbin/fdisk         ${util-linux}/sbin/fdisk \
-      --replace /sbin/sfdisk        ${util-linux}/sbin/sfdisk \
-      --replace /usr/bin/syslinux   ${syslinux}/bin/syslinux \
-      --replace /usr/bin/extlinux   ${syslinux}/sbin/extlinux \
-      --replace /usr/share/syslinux ${syslinux}/share/syslinux
-
-    substituteInPlace main.cpp \
-      --replace /usr/share/unetbootin $out/share/unetbootin
-
-    substituteInPlace unetbootin.desktop \
-      --replace /usr/bin $out/bin
-  '';
-
-  preConfigure = ''
-    lupdate unetbootin.pro
-    lrelease unetbootin.pro
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -t $out/bin                unetbootin
-    install -Dm644 -t $out/share/unetbootin   unetbootin_*.qm
-    install -Dm644 -t $out/share/applications unetbootin.desktop
-
-    runHook postInstall
-  '';
-
-  qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        mtools
-        p7zip
-        which
-      ]
-    }"
-    "--set QT_X11_NO_MITSHM 1"
-  ];
-
-  meta = {
-    description = "Tool to create bootable live USB drives from ISO images";
-    homepage = "https://unetbootin.github.io/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "unetbootin";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 954a9fa90031..3a5ab01cdb65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3675,8 +3675,6 @@ with pkgs;
     withPython = true;
   };
 
-  unetbootin = libsForQt5.callPackage ../tools/cd-dvd/unetbootin { };
-
   unrpa = with python3Packages; toPythonApplication unrpa;
 
   usort = with python3Packages; toPythonApplication usort;
