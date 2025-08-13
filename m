From: "seven_bear" <26707756+yueneiqi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collectl: init at 4.3.1
Date: Wed, 13 Aug 2025 11:31:06 +0000
Message-ID: <433361.patch.f7ea0699b7eb@nixpkgs.nixlore.dev>
In-Reply-To: <433361@nixpkgs.nixlore.dev>
References: <433361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433361/commits/f7ea0699b7eba78967c0642bce41d47cf83000ec
X-GitHub-Login: yueneiqi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add collectl performance monitoring tool for Linux systems. Collectl is a
light-weight performance monitoring tool capable of reporting interactively
as well as logging to disk on cpu, disk, infiniband, lustre, memory, network,
nfs, process, quadrics, slabs and more.

- Structured as by-name package following nixpkgs conventions
- Added update script for automated version bumps via SourceForge RSS
- Includes proper path patching for system utilities

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/co/collectl/linux.nix   | 127 +++++++++++++++++++++++++++
 pkgs/by-name/co/collectl/package.nix |  41 +++++++++
 pkgs/by-name/co/collectl/update.sh   |  51 +++++++++++
 3 files changed, 219 insertions(+)
 create mode 100644 pkgs/by-name/co/collectl/linux.nix
 create mode 100644 pkgs/by-name/co/collectl/package.nix
 create mode 100755 pkgs/by-name/co/collectl/update.sh

diff --git a/pkgs/by-name/co/collectl/linux.nix b/pkgs/by-name/co/collectl/linux.nix
new file mode 100644
index 000000000000..b8f4e0dce55b
--- /dev/null
+++ b/pkgs/by-name/co/collectl/linux.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  gzip,
+  coreutils,
+  gnugrep,
+  inetutils,
+  openssh,
+
+  pname,
+  version,
+  meta,
+  passthru,
+}:
+
+stdenv.mkDerivation rec {
+  inherit
+    pname
+    version
+    meta
+    passthru
+    ;
+
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/collectl/files/collectl-${version}.src.tar.gz/download";
+    name = "collectl-${version}.src.tar.gz";
+    sha256 = "2187264d974b36a653c8a4b028ac6eeab23e1885f8b2563a33f06358f39889f1";
+  };
+
+  nativeBuildInputs = [ gzip ];
+
+  buildInputs = [ perl ];
+
+  propagatedBuildInputs = [
+    coreutils # provides hostname, cat, and other utilities
+    gnugrep # provides grep
+    inetutils # provides ping
+    openssh # provides ssh
+  ];
+
+  # No build phase needed - these are Perl scripts
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # Define directory variables following INSTALL script style
+    BINDIR=$out/bin
+    DOCDIR=$out/share/doc/collectl
+    SHRDIR=$out/share/collectl
+    MANDIR=$out/share/man/man1
+    ETCDIR=$out/etc
+    LOGDIR=$out/var/log/collectl
+
+    # Create directory structure
+    mkdir -p $BINDIR
+    mkdir -p $DOCDIR
+    mkdir -p $SHRDIR
+    mkdir -p $MANDIR
+    mkdir -p $ETCDIR
+    mkdir -p $SHRDIR/util
+    mkdir -p $LOGDIR
+
+    # Install main executables
+    cp collectl colmux $BINDIR
+
+    # Install configuration
+    cp collectl.conf $ETCDIR
+
+    # Install documentation
+    cp docs/* $DOCDIR
+    cp GPL ARTISTIC COPYING RELEASE-collectl $DOCDIR
+
+    # Install Perl modules and utilities
+    cp UNINSTALL $SHRDIR
+    cp formatit.ph lexpr.ph gexpr.ph misc.ph $SHRDIR
+    cp hello.ph graphite.ph envrules.std statsd.ph $SHRDIR
+    cp vmstat.ph vnet.ph vmsum.ph $SHRDIR
+    cp client.pl $SHRDIR/util
+
+    # Install and compress man pages
+    cp man1/* $MANDIR
+    gzip -f $MANDIR/collectl*
+
+    # Set permissions
+    chmod 755 $BINDIR/collectl $BINDIR/colmux
+    chmod 444 $ETCDIR/collectl.conf
+    chmod 444 $SHRDIR/*.ph
+    chmod 755 $SHRDIR/util/*
+
+    runHook postInstall
+  '';
+
+  # Patch hardcoded paths to system utilities
+  postFixup = ''
+    # Patch hardcoded paths in collectl
+    substituteInPlace $out/bin/collectl \
+      --replace-fail "'/bin/cat'" "'${coreutils}/bin/cat'" \
+      --replace-fail "'/bin/grep'" "'${gnugrep}/bin/grep'" \
+      --replace-fail '`/bin/hostname`' '`${inetutils}/bin/hostname`' \
+      --replace-fail '`hostname`' '`${inetutils}/bin/hostname`' \
+      --replace-fail '$configFile="$BinDir/$ConfigFile;$etcDir/$ConfigFile";' '$configFile="$BinDir/../etc/$ConfigFile;$etcDir/$ConfigFile";'
+
+    # Patch hardcoded paths in colmux
+    substituteInPlace $out/bin/colmux \
+      --replace-fail "'/bin/ping'" "'${inetutils}/bin/ping'" \
+      --replace-fail "'/bin/grep'" "'${gnugrep}/bin/grep'" \
+      --replace-fail '`hostname`' '`${inetutils}/bin/hostname`' \
+      --replace-fail '/usr/bin/ssh' '${openssh}/bin/ssh'
+
+    # Patch hardcoded paths in formatit.ph
+    substituteInPlace $out/share/collectl/formatit.ph \
+      --replace-fail '`hostname`' '`${inetutils}/bin/hostname`'
+
+    # Patch hardcoded paths in graphite.ph
+    substituteInPlace $out/share/collectl/graphite.ph \
+      --replace-fail '`hostname`' '`${inetutils}/bin/hostname`' \
+      --replace-fail '`hostname -f`' '`${inetutils}/bin/hostname -f`'
+
+    # Patch hardcoded paths in vmsum.ph
+    substituteInPlace $out/share/collectl/vmsum.ph \
+      --replace-fail '`hostname`' '`${inetutils}/bin/hostname`'
+  '';
+
+}
diff --git a/pkgs/by-name/co/collectl/package.nix b/pkgs/by-name/co/collectl/package.nix
new file mode 100644
index 000000000000..9f6b04d6abca
--- /dev/null
+++ b/pkgs/by-name/co/collectl/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  callPackage,
+}:
+
+let
+  pname = "collectl";
+  version = "4.3.1";
+
+  meta = with lib; {
+    description = "Performance monitoring tool for Linux systems";
+    longDescription = ''
+      Collectl is a light-weight performance monitoring tool capable of reporting
+      interactively as well as logging to disk. It reports statistics on cpu, disk,
+      infiniband, lustre, memory, network, nfs, process, quadrics, slabs and more
+      in easy to read format.
+    '';
+    homepage = "https://collectl.sourceforge.net/";
+    downloadPage = "https://sourceforge.net/projects/collectl/files/";
+    license = with licenses; [
+      artistic1
+      gpl1Plus
+    ];
+    maintainers = with maintainers; [ loberman ];
+    platforms = platforms.linux;
+    mainProgram = "collectl";
+  };
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+in
+callPackage ./linux.nix {
+  inherit
+    pname
+    version
+    meta
+    passthru
+    ;
+}
diff --git a/pkgs/by-name/co/collectl/update.sh b/pkgs/by-name/co/collectl/update.sh
new file mode 100755
index 000000000000..3e32fb9e26e2
--- /dev/null
+++ b/pkgs/by-name/co/collectl/update.sh
@@ -0,0 +1,51 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+if [[ ! "$(basename $ROOT)" == "collectl" || ! -f "$ROOT/package.nix" ]]; then
+  echo "error: Not in the collectl folder" >&2
+  exit 1
+fi
+
+PACKAGE_NIX="$ROOT/package.nix"
+LINUX_NIX="$ROOT/linux.nix"
+
+# Get latest version from SourceForge RSS feed
+COLLECTL_LATEST_VER="$(curl -s "https://sourceforge.net/projects/collectl/rss?path=/" | grep -oP 'collectl-\K[0-9]+\.[0-9]+\.[0-9]+(?=\.src\.tar\.gz)' | sort -V | tail -n1)"
+COLLECTL_CURRENT_VER="$(grep -oP 'version = "\K[^"]+' "$PACKAGE_NIX")"
+
+if [[ "$COLLECTL_LATEST_VER" == "" ]]; then
+  echo "error: could not fetch collectl latest version from SourceForge RSS" >&2
+  exit 1
+fi
+
+if [[ "$COLLECTL_LATEST_VER" == "$COLLECTL_CURRENT_VER" ]]; then
+  echo "collectl is up-to-date"
+  exit 0
+fi
+
+get_hash() {
+  # $1: URL
+  nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$1")"
+}
+
+replace_hash_in_file() {
+  # $1: file
+  # $2: new hash
+  sed -i "s#sha256 = \".*\"#sha256 = \"$2\"#g" "$1"
+}
+
+replace_version_in_file() {
+  # $1: file
+  # $2: new version
+  sed -i "s#version = \".*\";#version = \"$2\";#g" "$1"
+}
+
+COLLECTL_HASH="$(get_hash "https://sourceforge.net/projects/collectl/files/collectl-${COLLECTL_LATEST_VER}.src.tar.gz/download")"
+
+replace_hash_in_file "$LINUX_NIX" "$COLLECTL_HASH"
+replace_version_in_file "$PACKAGE_NIX" "$COLLECTL_LATEST_VER"
+
+echo "Updated collectl from $COLLECTL_CURRENT_VER to $COLLECTL_LATEST_VER"
