From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] qsampler: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:27 +0000
Message-ID: <454032.patch.ffa273ca0cdd@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/ffa273ca0cdd894176abd4e1040b94dda88d94a3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/qsampler/default.nix | 49 --------------------
 pkgs/by-name/qs/qsampler/package.nix         | 49 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/audio/qsampler/default.nix
 create mode 100644 pkgs/by-name/qs/qsampler/package.nix

diff --git a/pkgs/applications/audio/qsampler/default.nix b/pkgs/applications/audio/qsampler/default.nix
deleted file mode 100644
index 46e7a5c7fea3..000000000000
--- a/pkgs/applications/audio/qsampler/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  fetchurl,
-  autoconf,
-  automake,
-  libtool,
-  pkg-config,
-  qttools,
-  liblscp,
-  libgig,
-  qtbase,
-  mkDerivation,
-}:
-
-mkDerivation rec {
-  pname = "qsampler";
-  version = "0.6.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/qsampler/${pname}-${version}.tar.gz";
-    sha256 = "1wr7k739zx2nz00b810f60g9k3y92w05nfci987hw7y2sks9rd8j";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-    pkg-config
-    qttools
-  ];
-  buildInputs = [
-    liblscp
-    libgig
-    qtbase
-  ];
-
-  preConfigure = "make -f Makefile.svn";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "http://www.linuxsampler.org";
-    description = "Graphical frontend to LinuxSampler";
-    mainProgram = "qsampler";
-    license = licenses.gpl2;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/qs/qsampler/package.nix b/pkgs/by-name/qs/qsampler/package.nix
new file mode 100644
index 000000000000..1abc916de994
--- /dev/null
+++ b/pkgs/by-name/qs/qsampler/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+  liblscp,
+  libgig,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qsampler";
+  version = "0.6.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/qsampler/qsampler-${finalAttrs.version}.tar.gz";
+    sha256 = "1wr7k739zx2nz00b810f60g9k3y92w05nfci987hw7y2sks9rd8j";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkg-config
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    liblscp
+    libgig
+    libsForQt5.qtbase
+  ];
+
+  preConfigure = "make -f Makefile.svn";
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "http://www.linuxsampler.org";
+    description = "Graphical frontend to LinuxSampler";
+    mainProgram = "qsampler";
+    license = lib.licenses.gpl2;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ce134137a6e..77825ef64ec5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12218,8 +12218,6 @@ with pkgs;
 
   qnotero = libsForQt5.callPackage ../applications/office/qnotero { };
 
-  qsampler = libsForQt5.callPackage ../applications/audio/qsampler { };
-
   qsstv = qt5.callPackage ../applications/radio/qsstv { };
 
   qsyncthingtray = libsForQt5.callPackage ../applications/misc/qsyncthingtray { };
