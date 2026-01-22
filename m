From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] gpm: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:56 +0000
Message-ID: <482587.patch.042481f972ac@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/042481f972ac5caacc937a02ef79e01236459565
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gp/gpm/package.nix | 92 +++++++++++++++++++++++++++++++++
 pkgs/servers/gpm/default.nix    | 92 ---------------------------------
 pkgs/top-level/all-packages.nix |  4 --
 3 files changed, 92 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/by-name/gp/gpm/package.nix
 delete mode 100644 pkgs/servers/gpm/default.nix

diff --git a/pkgs/by-name/gp/gpm/package.nix b/pkgs/by-name/gp/gpm/package.nix
new file mode 100644
index 000000000000..3ab2e882b896
--- /dev/null
+++ b/pkgs/by-name/gp/gpm/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  automake,
+  autoconf,
+  libtool,
+  flex,
+  bison,
+  texinfo,
+  fetchpatch,
+  pkgsStatic,
+  withNcurses ? false,
+  ncurses,
+}:
+
+stdenv.mkDerivation {
+  pname = "gpm";
+  version = "unstable-2020-06-17";
+
+  src = fetchFromGitHub {
+    owner = "telmich";
+    repo = "gpm";
+    rev = "e82d1a653ca94aa4ed12441424da6ce780b1e530";
+    sha256 = "0ndn6dwc87slvyqp2cnbb02a6hkjwb6zjhs6viysykv06hq7ihy6";
+  };
+
+  postPatch = ''
+    substituteInPlace src/prog/gpm-root.y --replace __sigemptyset sigemptyset
+  '';
+
+  nativeBuildInputs = [
+    automake
+    autoconf
+    libtool
+    flex
+    bison
+    texinfo
+  ];
+  buildInputs = [ ncurses ];
+
+  hardeningDisable = [ "format" ];
+
+  patches = [
+    (fetchpatch {
+      # pull request telmich/gpm#42
+      url = "https://github.com/kaction/gpm/commit/217b4fe4c9b62298a4e9a54c1f07e3b52b013a09.patch";
+      sha256 = "1f74h12iph4z1dldbxk9imcq11805c3ai2xhbsqvx8jpjrcfp19q";
+    })
+
+    # Pull fix pending upstream inclusion to fix parallel installation:
+    #   https://github.com/telmich/gpm/pull/43
+    (fetchpatch {
+      name = "parallel-install.patch";
+      url = "https://github.com/telmich/gpm/commit/a88fb82a7afe96e872bb31c554e9ad5888f5a451.patch";
+      sha256 = "0g1jhz9bjw7vqjv922xkhs8xkjxdqh11nj38jj3c8nv5lcil76nx";
+    })
+  ];
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    (if withNcurses then "--with-curses" else "--without-curses")
+    # The code won't compile in c23 mode.
+    # https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters
+    "CFLAGS=-std=gnu17"
+  ];
+
+  enableParallelBuilding = true;
+
+  # Provide libgpm.so for compatibility
+  postInstall = ''
+    if test -e "$out/lib/libgpm.so.2"; then
+      ln -sv "$out/lib/libgpm.so.2" "$out/lib/libgpm.so"
+    else
+      rm -f "$out/lib/libgpm.so.2"
+    fi
+  '';
+
+  passthru.tests.static = pkgsStatic.gpm;
+
+  meta = {
+    homepage = "https://www.nico.schottelius.org/software/gpm/";
+    description = "Daemon that provides mouse support on the Linux console";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.cygwin;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
deleted file mode 100644
index 7552e6fbf13c..000000000000
--- a/pkgs/servers/gpm/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  automake,
-  autoconf,
-  libtool,
-  flex,
-  bison,
-  texinfo,
-  fetchpatch,
-  pkgsStatic,
-  withNcurses ? true,
-  ncurses,
-}:
-
-stdenv.mkDerivation {
-  pname = "gpm";
-  version = "unstable-2020-06-17";
-
-  src = fetchFromGitHub {
-    owner = "telmich";
-    repo = "gpm";
-    rev = "e82d1a653ca94aa4ed12441424da6ce780b1e530";
-    sha256 = "0ndn6dwc87slvyqp2cnbb02a6hkjwb6zjhs6viysykv06hq7ihy6";
-  };
-
-  postPatch = ''
-    substituteInPlace src/prog/gpm-root.y --replace __sigemptyset sigemptyset
-  '';
-
-  nativeBuildInputs = [
-    automake
-    autoconf
-    libtool
-    flex
-    bison
-    texinfo
-  ];
-  buildInputs = [ ncurses ];
-
-  hardeningDisable = [ "format" ];
-
-  patches = [
-    (fetchpatch {
-      # pull request telmich/gpm#42
-      url = "https://github.com/kaction/gpm/commit/217b4fe4c9b62298a4e9a54c1f07e3b52b013a09.patch";
-      sha256 = "1f74h12iph4z1dldbxk9imcq11805c3ai2xhbsqvx8jpjrcfp19q";
-    })
-
-    # Pull fix pending upstream inclusion to fix parallel installation:
-    #   https://github.com/telmich/gpm/pull/43
-    (fetchpatch {
-      name = "parallel-install.patch";
-      url = "https://github.com/telmich/gpm/commit/a88fb82a7afe96e872bb31c554e9ad5888f5a451.patch";
-      sha256 = "0g1jhz9bjw7vqjv922xkhs8xkjxdqh11nj38jj3c8nv5lcil76nx";
-    })
-  ];
-  preConfigure = ''
-    ./autogen.sh
-  '';
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    (if withNcurses then "--with-curses" else "--without-curses")
-    # The code won't compile in c23 mode.
-    # https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters
-    "CFLAGS=-std=gnu17"
-  ];
-
-  enableParallelBuilding = true;
-
-  # Provide libgpm.so for compatibility
-  postInstall = ''
-    if test -e "$out/lib/libgpm.so.2"; then
-      ln -sv "$out/lib/libgpm.so.2" "$out/lib/libgpm.so"
-    else
-      rm -f "$out/lib/libgpm.so.2"
-    fi
-  '';
-
-  passthru.tests.static = pkgsStatic.gpm;
-
-  meta = {
-    homepage = "https://www.nico.schottelius.org/software/gpm/";
-    description = "Daemon that provides mouse support on the Linux console";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux ++ lib.platforms.cygwin;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86fc01636272..de165ae87e6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9276,10 +9276,6 @@ with pkgs;
   fuse2 = lowPrio (if stdenv.hostPlatform.isDarwin then macfuse-stubs else fusePackages.fuse_2);
   fuse3 = fusePackages.fuse_3;
 
-  gpm = callPackage ../servers/gpm {
-    withNcurses = false; # Keep curses disabled for lack of value
-  };
-
   gpm-ncurses = gpm.override { withNcurses = true; };
 
   btop-cuda = btop.override { cudaSupport = true; };
