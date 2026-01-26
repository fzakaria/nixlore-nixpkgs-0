From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] mergerfs{,-tools}: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:28 +0000
Message-ID: <483842.patch.2f68dc472fd1@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/2f68dc472fd1c5a35fd29d19f2988ad3f3778a7f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/me/mergerfs-tools/package.nix  | 43 ++++++++++++
 pkgs/by-name/me/mergerfs/package.nix        | 76 +++++++++++++++++++++
 pkgs/tools/filesystems/mergerfs/default.nix | 76 ---------------------
 pkgs/tools/filesystems/mergerfs/tools.nix   | 43 ------------
 pkgs/top-level/all-packages.nix             |  4 --
 5 files changed, 119 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/me/mergerfs-tools/package.nix
 create mode 100644 pkgs/by-name/me/mergerfs/package.nix
 delete mode 100644 pkgs/tools/filesystems/mergerfs/default.nix
 delete mode 100644 pkgs/tools/filesystems/mergerfs/tools.nix

diff --git a/pkgs/by-name/me/mergerfs-tools/package.nix b/pkgs/by-name/me/mergerfs-tools/package.nix
new file mode 100644
index 000000000000..0edb96509d45
--- /dev/null
+++ b/pkgs/by-name/me/mergerfs-tools/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  coreutils,
+  makeWrapper,
+  rsync,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mergerfs-tools";
+  version = "20230912";
+
+  src = fetchFromGitHub {
+    owner = "trapexit";
+    repo = pname;
+    rev = "80d6c9511da554009415d67e7c0ead1256c1fc41";
+    hash = "sha256-9sn2ziIjes2squSGbjjXVch2zDFjQruWB4282p4jWcY=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ python3 ];
+
+  makeFlags = [
+    "INSTALL=${coreutils}/bin/install"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/mergerfs.balance --prefix PATH : ${lib.makeBinPath [ rsync ]}
+    wrapProgram $out/bin/mergerfs.dup --prefix PATH : ${lib.makeBinPath [ rsync ]}
+    wrapProgram $out/bin/mergerfs.mktrash --prefix PATH : ${lib.makeBinPath [ python3.pkgs.xattr ]}
+  '';
+
+  meta = {
+    description = "Optional tools to help manage data in a mergerfs pool";
+    homepage = "https://github.com/trapexit/mergerfs-tools";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ makefu ];
+  };
+}
diff --git a/pkgs/by-name/me/mergerfs/package.nix b/pkgs/by-name/me/mergerfs/package.nix
new file mode 100644
index 000000000000..fa15973aec95
--- /dev/null
+++ b/pkgs/by-name/me/mergerfs/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  automake,
+  autoconf,
+  pkg-config,
+  gettext,
+  libtool,
+  pandoc,
+  which,
+  attr,
+  libiconv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mergerfs";
+  version = "2.41.1";
+
+  src = fetchFromGitHub {
+    owner = "trapexit";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-pXge+/5Ti4+e0aSbWLg6roIcg+3foAvSHP/Obd0EiE4=";
+  };
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=unused-result"
+    "-Wno-error=maybe-uninitialized"
+
+    # NOTE: _FORTIFY_SOURCE requires compiling with optimization (-O)
+    "-O"
+  ];
+
+  nativeBuildInputs = [
+    automake
+    autoconf
+    pkg-config
+    gettext
+    libtool
+    pandoc
+    which
+  ];
+
+  buildInputs = [
+    attr
+    libiconv
+  ];
+
+  preConfigure = ''
+    echo "${version}" > VERSION
+  '';
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "XATTR_AVAILABLE=1"
+    "PREFIX=/"
+    "SBINDIR=/bin"
+    "CHMOD=true"
+    "CHOWN=true"
+  ];
+  enableParallelBuilding = true;
+
+  postFixup = ''
+    ln -srf $out/bin/mergerfs $out/bin/mount.fuse.mergerfs
+    ln -srf $out/bin/mergerfs $out/bin/mount.mergerfs
+  '';
+
+  meta = {
+    description = "FUSE based union filesystem";
+    homepage = "https://github.com/trapexit/mergerfs";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ makefu ];
+  };
+}
diff --git a/pkgs/tools/filesystems/mergerfs/default.nix b/pkgs/tools/filesystems/mergerfs/default.nix
deleted file mode 100644
index fa15973aec95..000000000000
--- a/pkgs/tools/filesystems/mergerfs/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  automake,
-  autoconf,
-  pkg-config,
-  gettext,
-  libtool,
-  pandoc,
-  which,
-  attr,
-  libiconv,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mergerfs";
-  version = "2.41.1";
-
-  src = fetchFromGitHub {
-    owner = "trapexit";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-pXge+/5Ti4+e0aSbWLg6roIcg+3foAvSHP/Obd0EiE4=";
-  };
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=unused-result"
-    "-Wno-error=maybe-uninitialized"
-
-    # NOTE: _FORTIFY_SOURCE requires compiling with optimization (-O)
-    "-O"
-  ];
-
-  nativeBuildInputs = [
-    automake
-    autoconf
-    pkg-config
-    gettext
-    libtool
-    pandoc
-    which
-  ];
-
-  buildInputs = [
-    attr
-    libiconv
-  ];
-
-  preConfigure = ''
-    echo "${version}" > VERSION
-  '';
-
-  makeFlags = [
-    "DESTDIR=${placeholder "out"}"
-    "XATTR_AVAILABLE=1"
-    "PREFIX=/"
-    "SBINDIR=/bin"
-    "CHMOD=true"
-    "CHOWN=true"
-  ];
-  enableParallelBuilding = true;
-
-  postFixup = ''
-    ln -srf $out/bin/mergerfs $out/bin/mount.fuse.mergerfs
-    ln -srf $out/bin/mergerfs $out/bin/mount.mergerfs
-  '';
-
-  meta = {
-    description = "FUSE based union filesystem";
-    homepage = "https://github.com/trapexit/mergerfs";
-    license = lib.licenses.isc;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ makefu ];
-  };
-}
diff --git a/pkgs/tools/filesystems/mergerfs/tools.nix b/pkgs/tools/filesystems/mergerfs/tools.nix
deleted file mode 100644
index 0edb96509d45..000000000000
--- a/pkgs/tools/filesystems/mergerfs/tools.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  coreutils,
-  makeWrapper,
-  rsync,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mergerfs-tools";
-  version = "20230912";
-
-  src = fetchFromGitHub {
-    owner = "trapexit";
-    repo = pname;
-    rev = "80d6c9511da554009415d67e7c0ead1256c1fc41";
-    hash = "sha256-9sn2ziIjes2squSGbjjXVch2zDFjQruWB4282p4jWcY=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ python3 ];
-
-  makeFlags = [
-    "INSTALL=${coreutils}/bin/install"
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/mergerfs.balance --prefix PATH : ${lib.makeBinPath [ rsync ]}
-    wrapProgram $out/bin/mergerfs.dup --prefix PATH : ${lib.makeBinPath [ rsync ]}
-    wrapProgram $out/bin/mergerfs.mktrash --prefix PATH : ${lib.makeBinPath [ python3.pkgs.xattr ]}
-  '';
-
-  meta = {
-    description = "Optional tools to help manage data in a mergerfs pool";
-    homepage = "https://github.com/trapexit/mergerfs-tools";
-    license = lib.licenses.isc;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ makefu ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e255c086aadf..1f5ae14ff430 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7201,10 +7201,6 @@ with pkgs;
   mbedtls_2 = callPackage ../development/libraries/mbedtls/2.nix { };
   mbedtls = callPackage ../development/libraries/mbedtls/3.nix { };
 
-  mergerfs = callPackage ../tools/filesystems/mergerfs { };
-
-  mergerfs-tools = callPackage ../tools/filesystems/mergerfs/tools.nix { };
-
   simple-dftd3 = callPackage ../development/libraries/science/chemistry/simple-dftd3 { };
 
   tblite = callPackage ../development/libraries/science/chemistry/tblite { };
