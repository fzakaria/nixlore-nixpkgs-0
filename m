From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] libdvdread{,_4_9_9}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:40 +0000
Message-ID: <480855.patch.4ed18699f7c4@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/4ed18699f7c4dee7de08de2ad3f2b3275f0431dc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libdvdread/package.nix        | 43 +++++++++++++++++++
 pkgs/by-name/li/libdvdread_4_9_9/package.nix  | 32 ++++++++++++++
 .../libraries/libdvdread/4.9.9.nix            | 32 --------------
 .../libraries/libdvdread/default.nix          | 43 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 5 files changed, 75 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/li/libdvdread/package.nix
 create mode 100644 pkgs/by-name/li/libdvdread_4_9_9/package.nix
 delete mode 100644 pkgs/development/libraries/libdvdread/4.9.9.nix
 delete mode 100644 pkgs/development/libraries/libdvdread/default.nix

diff --git a/pkgs/by-name/li/libdvdread/package.nix b/pkgs/by-name/li/libdvdread/package.nix
new file mode 100644
index 000000000000..4b2bd41af972
--- /dev/null
+++ b/pkgs/by-name/li/libdvdread/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  libdvdcss,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdvdread";
+  version = "7.0.1";
+
+  src = fetchurl {
+    url = "http://get.videolan.org/libdvdread/${finalAttrs.version}/libdvdread-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Lj4EowXBXDljqgOuG5qDwdI5iAAD/PPd6YbTlDNV1Ac=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [ libdvdcss ];
+
+  mesonFlags = [
+    (lib.mesonEnable "libdvdcss" true)
+  ];
+
+  postInstall = ''
+    ln -s dvdread $out/include/libdvdread
+  '';
+
+  meta = {
+    homepage = "http://dvdnav.mplayerhq.hu/";
+    description = "Library for reading DVDs";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.wmertens ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/li/libdvdread_4_9_9/package.nix b/pkgs/by-name/li/libdvdread_4_9_9/package.nix
new file mode 100644
index 000000000000..c1b1e9b3f967
--- /dev/null
+++ b/pkgs/by-name/li/libdvdread_4_9_9/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libdvdcss,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libdvdread";
+  version = "4.9.9";
+
+  src = fetchurl {
+    url = "http://dvdnav.mplayerhq.hu/releases/libdvdread-${version}.tar.xz";
+    sha256 = "d91275471ef69d488b05cf15c60e1cd65e17648bfc692b405787419f47ca424a";
+  };
+
+  buildInputs = [ libdvdcss ];
+
+  NIX_LDFLAGS = "-ldvdcss";
+
+  postInstall = ''
+    ln -s dvdread $out/include/libdvdread
+  '';
+
+  meta = {
+    homepage = "http://dvdnav.mplayerhq.hu/";
+    description = "Library for reading DVDs";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.wmertens ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/libdvdread/4.9.9.nix b/pkgs/development/libraries/libdvdread/4.9.9.nix
deleted file mode 100644
index c1b1e9b3f967..000000000000
--- a/pkgs/development/libraries/libdvdread/4.9.9.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libdvdcss,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libdvdread";
-  version = "4.9.9";
-
-  src = fetchurl {
-    url = "http://dvdnav.mplayerhq.hu/releases/libdvdread-${version}.tar.xz";
-    sha256 = "d91275471ef69d488b05cf15c60e1cd65e17648bfc692b405787419f47ca424a";
-  };
-
-  buildInputs = [ libdvdcss ];
-
-  NIX_LDFLAGS = "-ldvdcss";
-
-  postInstall = ''
-    ln -s dvdread $out/include/libdvdread
-  '';
-
-  meta = {
-    homepage = "http://dvdnav.mplayerhq.hu/";
-    description = "Library for reading DVDs";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.wmertens ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/libdvdread/default.nix b/pkgs/development/libraries/libdvdread/default.nix
deleted file mode 100644
index 4b2bd41af972..000000000000
--- a/pkgs/development/libraries/libdvdread/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  libdvdcss,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libdvdread";
-  version = "7.0.1";
-
-  src = fetchurl {
-    url = "http://get.videolan.org/libdvdread/${finalAttrs.version}/libdvdread-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Lj4EowXBXDljqgOuG5qDwdI5iAAD/PPd6YbTlDNV1Ac=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [ libdvdcss ];
-
-  mesonFlags = [
-    (lib.mesonEnable "libdvdcss" true)
-  ];
-
-  postInstall = ''
-    ln -s dvdread $out/include/libdvdread
-  '';
-
-  meta = {
-    homepage = "http://dvdnav.mplayerhq.hu/";
-    description = "Library for reading DVDs";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.wmertens ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7baf6687d940..9024a74fc447 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7143,9 +7143,6 @@ with pkgs;
   libdbusmenu-gtk2 = libdbusmenu.override { gtkVersion = "2"; };
   libdbusmenu-gtk3 = libdbusmenu.override { gtkVersion = "3"; };
 
-  libdvdread = callPackage ../development/libraries/libdvdread { };
-  libdvdread_4_9_9 = callPackage ../development/libraries/libdvdread/4.9.9.nix { };
-
   dwarfdump = libdwarf.bin;
 
   libfm-extra = libfm.override {
