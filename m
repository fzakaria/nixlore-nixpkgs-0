From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/32] {dbus,makeDBusConf}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:32 +0000
Message-ID: <479415.patch.29b232513828@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/29b232513828ab16768d194bc93664423a00a0de
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../db/dbus/implement-getgrouplist.patch      | 108 +++++++++++++
 pkgs/by-name/db/dbus/package.nix              | 144 ++++++++++++++++++
 .../ma/makeDBusConf/make-session-conf.xsl     |  36 +++++
 .../ma/makeDBusConf/make-system-conf.xsl      |  39 +++++
 pkgs/by-name/ma/makeDBusConf/package.nix      |  50 ++++++
 pkgs/development/libraries/dbus/default.nix   | 144 ------------------
 .../dbus/implement-getgrouplist.patch         | 108 -------------
 .../libraries/dbus/make-dbus-conf.nix         |  50 ------
 .../libraries/dbus/make-session-conf.xsl      |  36 -----
 .../libraries/dbus/make-system-conf.xsl       |  39 -----
 pkgs/top-level/all-packages.nix               |   4 -
 11 files changed, 377 insertions(+), 381 deletions(-)
 create mode 100644 pkgs/by-name/db/dbus/implement-getgrouplist.patch
 create mode 100644 pkgs/by-name/db/dbus/package.nix
 create mode 100644 pkgs/by-name/ma/makeDBusConf/make-session-conf.xsl
 create mode 100644 pkgs/by-name/ma/makeDBusConf/make-system-conf.xsl
 create mode 100644 pkgs/by-name/ma/makeDBusConf/package.nix
 delete mode 100644 pkgs/development/libraries/dbus/default.nix
 delete mode 100644 pkgs/development/libraries/dbus/implement-getgrouplist.patch
 delete mode 100644 pkgs/development/libraries/dbus/make-dbus-conf.nix
 delete mode 100644 pkgs/development/libraries/dbus/make-session-conf.xsl
 delete mode 100644 pkgs/development/libraries/dbus/make-system-conf.xsl

diff --git a/pkgs/by-name/db/dbus/implement-getgrouplist.patch b/pkgs/by-name/db/dbus/implement-getgrouplist.patch
new file mode 100644
index 000000000000..e3a4a25cb720
--- /dev/null
+++ b/pkgs/by-name/db/dbus/implement-getgrouplist.patch
@@ -0,0 +1,108 @@
+Compatibility patch for Illumos/Solaris and possibly other platforms.
+Implements getgrouplist when not provided by OS.
+Without it, only the user's primary group is used in authentication!
+--- 	1970-01-01 00:00:00.000000000 +0000
++++ dbus-1.6.8/dbus/getgrouplist.c	2013-02-28 13:10:51.081792722 +0000
+@@ -0,0 +1,89 @@
++/*	$OpenBSD: getgrouplist.c,v 1.12 2005/08/08 08:05:34 espie Exp $ */
++/*
++ * Copyright (c) 1991, 1993
++ *	The Regents of the University of California.  All rights reserved.
++ *
++ * Redistribution and use in source and binary forms, with or without
++ * modification, are permitted provided that the following conditions
++ * are met:
++ * 1. Redistributions of source code must retain the above copyright
++ *    notice, this list of conditions and the following disclaimer.
++ * 2. Redistributions in binary form must reproduce the above copyright
++ *    notice, this list of conditions and the following disclaimer in the
++ *    documentation and/or other materials provided with the distribution.
++ * 3. Neither the name of the University nor the names of its contributors
++ *    may be used to endorse or promote products derived from this software
++ *    without specific prior written permission.
++ *
++ * THIS SOFTWARE IS PROVIDED BY THE REGENTS AND CONTRIBUTORS ``AS IS'' AND
++ * ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
++ * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
++ * ARE DISCLAIMED.  IN NO EVENT SHALL THE REGENTS OR CONTRIBUTORS BE LIABLE
++ * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
++ * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
++ * OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
++ * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
++ * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
++ * OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
++ * SUCH DAMAGE.
++ */
++
++/* OPENBSD ORIGINAL: lib/libc/gen/getgrouplist.c */
++
++/*
++ * get credential
++ */
++#include <sys/types.h>
++#include <string.h>
++#include <unistd.h>
++#include <grp.h>
++
++int
++getgrouplist(const char *uname, gid_t agroup, gid_t *groups, int *grpcnt)
++{
++	struct group *grp;
++	int i, ngroups;
++	int ret, maxgroups;
++	int bail;
++
++	ret = 0;
++	ngroups = 0;
++	maxgroups = *grpcnt;
++
++	/*
++	 * install primary group
++	 */
++	if (ngroups >= maxgroups) {
++		*grpcnt = ngroups;
++		return (-1);
++	}
++	groups[ngroups++] = agroup;
++
++	/*
++	 * Scan the group file to find additional groups.
++	 */
++	setgrent();
++	while ((grp = getgrent())) {
++		if (grp->gr_gid == agroup)
++			continue;
++		for (bail = 0, i = 0; bail == 0 && i < ngroups; i++)
++			if (groups[i] == grp->gr_gid)
++				bail = 1;
++		if (bail)
++			continue;
++		for (i = 0; grp->gr_mem[i]; i++) {
++			if (!strcmp(grp->gr_mem[i], uname)) {
++				if (ngroups >= maxgroups) {
++					ret = -1;
++					goto out;
++				}
++				groups[ngroups++] = grp->gr_gid;
++				break;
++			}
++		}
++	}
++out:
++	endgrent();
++	*grpcnt = ngroups;
++	return (ret);
++}
+--- dbus-1.6.8/dbus/dbus-sysdeps-unix.c.orig	2013-02-28 13:08:52.171215237 +0000
++++ dbus-1.6.8/dbus/dbus-sysdeps-unix.c	2013-02-28 13:13:52.224615146 +0000
+@@ -21,6 +21,10 @@
+  * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA
+  *
+  */
++#ifndef HAVE_GETGROUPLIST
++#include "getgrouplist.c"
++#define HAVE_GETGROUPLIST
++#endif
+ 
+ #include <config.h>
+ 
diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
new file mode 100644
index 000000000000..5e38403c93cc
--- /dev/null
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -0,0 +1,144 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  expat,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  systemdMinimal,
+  audit,
+  libapparmor,
+  dbus,
+  docbook_xml_dtd_44,
+  docbook-xsl-nons,
+  xmlto,
+  autoreconfHook,
+  autoconf-archive,
+  x11Support ? (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dbus";
+  version = "1.14.10";
+
+  src = fetchurl {
+    url = "https://dbus.freedesktop.org/releases/dbus/dbus-${version}.tar.xz";
+    sha256 = "sha256-uh8h0r2dM52i1KqHgMCd8y/qh5mLc9ok9Jq53x42pQ8=";
+  };
+
+  patches = lib.optional stdenv.hostPlatform.isSunOS ./implement-getgrouplist.patch;
+
+  postPatch = ''
+    substituteInPlace bus/Makefile.am \
+      --replace 'install-data-hook:' 'disabled:' \
+      --replace '$(mkinstalldirs) $(DESTDIR)$(localstatedir)/run/dbus' ':'
+    substituteInPlace tools/Makefile.am \
+      --replace 'install-data-local:' 'disabled:' \
+      --replace 'installcheck-local:' 'disabled:'
+  ''
+  # cleanup of runtime references
+  + ''
+    substituteInPlace ./dbus/dbus-sysdeps-unix.c \
+      --replace 'DBUS_BINDIR "/dbus-launch"' "\"$lib/bin/dbus-launch\""
+    substituteInPlace ./tools/dbus-launch.c \
+      --replace 'DBUS_DAEMONDIR"/dbus-daemon"' '"/run/current-system/sw/bin/dbus-daemon"'
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+    "doc"
+    "man"
+  ];
+  separateDebugInfo = true;
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    pkg-config
+    docbook_xml_dtd_44
+    docbook-xsl-nons
+    xmlto
+  ];
+
+  propagatedBuildInputs = [
+    expat
+  ];
+
+  buildInputs =
+    lib.optionals x11Support (
+      with xorg;
+      [
+        libX11
+        libICE
+        libSM
+      ]
+    )
+    ++ lib.optional enableSystemd systemdMinimal
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      audit
+      libapparmor
+    ];
+  # ToDo: optional selinux?
+
+  __darwinAllowLocalNetworking = true;
+
+  configureFlags = [
+    "--enable-user-session"
+    "--enable-xml-docs"
+    "--libexecdir=${placeholder "out"}/libexec"
+    "--datadir=/etc"
+    "--localstatedir=/var"
+    "--runstatedir=/run"
+    "--sysconfdir=/etc"
+    "--with-session-socket-dir=/tmp"
+    "--with-system-pid-file=/run/dbus/pid"
+    "--with-system-socket=/run/dbus/system_bus_socket"
+    "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
+    "--with-systemduserunitdir=${placeholder "out"}/etc/systemd/user"
+  ]
+  ++ lib.optional (!x11Support) "--without-x"
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--enable-apparmor"
+    "--enable-libaudit"
+  ]
+  ++ lib.optionals enableSystemd [ "SYSTEMCTL=${systemdMinimal}/bin/systemctl" ];
+
+  NIX_CFLAGS_LINK = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-Wl,--as-needed";
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  makeFlags = [
+    # Fix paths in XML catalog broken by mismatching build/install datadir.
+    "dtddir=${placeholder "out"}/share/xml/dbus-1"
+  ];
+
+  installFlags = [
+    "sysconfdir=${placeholder "out"}/etc"
+    "datadir=${placeholder "out"}/share"
+  ];
+
+  # it's executed from $lib by absolute path
+  postFixup = ''
+    moveToOutput bin/dbus-launch "$lib"
+    ln -s "$lib/bin/dbus-launch" "$out/bin/"
+  '';
+
+  passthru = {
+    dbus-launch = "${dbus.lib}/bin/dbus-launch";
+  };
+
+  meta = {
+    description = "Simple interprocess messaging system";
+    homepage = "https://www.freedesktop.org/wiki/Software/dbus/";
+    changelog = "https://gitlab.freedesktop.org/dbus/dbus/-/blob/dbus-${version}/NEWS";
+    license = lib.licenses.gpl2Plus; # most is also under AFL-2.1
+    teams = [ lib.teams.freedesktop ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ma/makeDBusConf/make-session-conf.xsl b/pkgs/by-name/ma/makeDBusConf/make-session-conf.xsl
new file mode 100644
index 000000000000..a744905cdd39
--- /dev/null
+++ b/pkgs/by-name/ma/makeDBusConf/make-session-conf.xsl
@@ -0,0 +1,36 @@
+<?xml version="1.0"?>
+
+<!--
+  This script copies the original system.conf from the dbus
+  distribution, but sets paths from $serviceDirectories parameter
+  and suid helper from $suidHelper parameter.
+-->
+
+<xsl:stylesheet version="1.0"
+                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+                xmlns:str="http://exslt.org/strings"
+                extension-element-prefixes="str"
+                >
+
+  <xsl:output method='xml' encoding="UTF-8" doctype-system="busconfig.dtd" />
+
+  <xsl:param name="serviceDirectories" />
+  <xsl:param name="apparmor" />
+
+  <xsl:template match="/busconfig">
+    <busconfig>
+      <!-- We leave <standard_session_servicedirs/> because it includes XDG dirs and therefore user Nix profile. -->
+      <xsl:copy-of select="child::node()[name() != 'include' and name() != 'servicedir' and name() != 'includedir']" />
+
+      <!-- configure AppArmor -->
+      <apparmor mode="{$apparmor}"/>
+
+      <xsl:for-each select="str:tokenize($serviceDirectories)">
+        <servicedir><xsl:value-of select="." />/share/dbus-1/services</servicedir>
+        <includedir><xsl:value-of select="." />/etc/dbus-1/session.d</includedir>
+        <includedir><xsl:value-of select="." />/share/dbus-1/session.d</includedir>
+      </xsl:for-each>
+    </busconfig>
+  </xsl:template>
+
+</xsl:stylesheet>
diff --git a/pkgs/by-name/ma/makeDBusConf/make-system-conf.xsl b/pkgs/by-name/ma/makeDBusConf/make-system-conf.xsl
new file mode 100644
index 000000000000..06233e764e16
--- /dev/null
+++ b/pkgs/by-name/ma/makeDBusConf/make-system-conf.xsl
@@ -0,0 +1,39 @@
+<?xml version="1.0"?>
+
+<!--
+  This script copies the original system.conf from the dbus
+  distribution, but sets paths from $serviceDirectories parameter
+  and suid helper from $suidHelper parameter.
+-->
+
+<xsl:stylesheet version="1.0"
+                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+                xmlns:str="http://exslt.org/strings"
+                extension-element-prefixes="str"
+                >
+
+  <xsl:output method='xml' encoding="UTF-8" doctype-system="busconfig.dtd" />
+
+  <xsl:param name="serviceDirectories" />
+  <xsl:param name="suidHelper" />
+  <xsl:param name="apparmor" />
+
+  <xsl:template match="/busconfig">
+    <busconfig>
+      <xsl:copy-of select="child::node()[name() != 'include' and name() != 'standard_system_servicedirs' and name() != 'servicehelper' and name() != 'servicedir' and name() != 'includedir']" />
+
+      <!-- configure AppArmor -->
+      <apparmor mode="{$apparmor}"/>
+
+      <!-- set suid helper -->
+      <servicehelper><xsl:value-of select="$suidHelper" /></servicehelper>
+
+      <xsl:for-each select="str:tokenize($serviceDirectories)">
+        <servicedir><xsl:value-of select="." />/share/dbus-1/system-services</servicedir>
+        <includedir><xsl:value-of select="." />/etc/dbus-1/system.d</includedir>
+        <includedir><xsl:value-of select="." />/share/dbus-1/system.d</includedir>
+      </xsl:for-each>
+    </busconfig>
+  </xsl:template>
+
+</xsl:stylesheet>
diff --git a/pkgs/by-name/ma/makeDBusConf/package.nix b/pkgs/by-name/ma/makeDBusConf/package.nix
new file mode 100644
index 000000000000..1b98e3db0376
--- /dev/null
+++ b/pkgs/by-name/ma/makeDBusConf/package.nix
@@ -0,0 +1,50 @@
+{
+  runCommand,
+  libxslt,
+  dbus,
+  findXMLCatalogs,
+  serviceDirectories ? [ ],
+  suidHelper ? "/var/setuid-wrappers/dbus-daemon-launch-helper",
+  apparmor ? "disabled", # one of enabled, disabled, required
+}:
+
+/*
+  DBus has two configuration parsers -- normal and "trivial", which is used
+  for suid helper. Unfortunately the latter doesn't support <include>
+  directive. That means that we can't just place our configuration to
+  *-local.conf -- it needs to be in the main configuration file.
+*/
+runCommand "dbus-1"
+  {
+    inherit serviceDirectories suidHelper apparmor;
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+
+    nativeBuildInputs = [
+      libxslt.bin
+      findXMLCatalogs
+    ];
+
+    buildInputs = [
+      dbus.out
+    ];
+  }
+  ''
+    mkdir -p $out
+
+    xsltproc --nonet \
+      --stringparam serviceDirectories "$serviceDirectories" \
+      --stringparam suidHelper "$suidHelper" \
+      --stringparam apparmor "$apparmor" \
+      ${./make-system-conf.xsl} ${dbus}/share/dbus-1/system.conf \
+      > $out/system.conf
+    xsltproc --nonet \
+      --stringparam serviceDirectories "$serviceDirectories" \
+      --stringparam apparmor "$apparmor" \
+      ${./make-session-conf.xsl} ${dbus}/share/dbus-1/session.conf \
+      > $out/session.conf
+
+    # check if files are empty or only contain space characters
+    grep -q '[^[:space:]]' "$out/system.conf" || (echo "\"$out/system.conf\" was generated incorrectly and is empty, try building again." && exit 1)
+    grep -q '[^[:space:]]' "$out/session.conf" || (echo "\"$out/session.conf\" was generated incorrectly and is empty, try building again." && exit 1)
+  ''
diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
deleted file mode 100644
index 5e38403c93cc..000000000000
--- a/pkgs/development/libraries/dbus/default.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  expat,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  systemdMinimal,
-  audit,
-  libapparmor,
-  dbus,
-  docbook_xml_dtd_44,
-  docbook-xsl-nons,
-  xmlto,
-  autoreconfHook,
-  autoconf-archive,
-  x11Support ? (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
-  xorg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dbus";
-  version = "1.14.10";
-
-  src = fetchurl {
-    url = "https://dbus.freedesktop.org/releases/dbus/dbus-${version}.tar.xz";
-    sha256 = "sha256-uh8h0r2dM52i1KqHgMCd8y/qh5mLc9ok9Jq53x42pQ8=";
-  };
-
-  patches = lib.optional stdenv.hostPlatform.isSunOS ./implement-getgrouplist.patch;
-
-  postPatch = ''
-    substituteInPlace bus/Makefile.am \
-      --replace 'install-data-hook:' 'disabled:' \
-      --replace '$(mkinstalldirs) $(DESTDIR)$(localstatedir)/run/dbus' ':'
-    substituteInPlace tools/Makefile.am \
-      --replace 'install-data-local:' 'disabled:' \
-      --replace 'installcheck-local:' 'disabled:'
-  ''
-  # cleanup of runtime references
-  + ''
-    substituteInPlace ./dbus/dbus-sysdeps-unix.c \
-      --replace 'DBUS_BINDIR "/dbus-launch"' "\"$lib/bin/dbus-launch\""
-    substituteInPlace ./tools/dbus-launch.c \
-      --replace 'DBUS_DAEMONDIR"/dbus-daemon"' '"/run/current-system/sw/bin/dbus-daemon"'
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-    "doc"
-    "man"
-  ];
-  separateDebugInfo = true;
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    pkg-config
-    docbook_xml_dtd_44
-    docbook-xsl-nons
-    xmlto
-  ];
-
-  propagatedBuildInputs = [
-    expat
-  ];
-
-  buildInputs =
-    lib.optionals x11Support (
-      with xorg;
-      [
-        libX11
-        libICE
-        libSM
-      ]
-    )
-    ++ lib.optional enableSystemd systemdMinimal
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      audit
-      libapparmor
-    ];
-  # ToDo: optional selinux?
-
-  __darwinAllowLocalNetworking = true;
-
-  configureFlags = [
-    "--enable-user-session"
-    "--enable-xml-docs"
-    "--libexecdir=${placeholder "out"}/libexec"
-    "--datadir=/etc"
-    "--localstatedir=/var"
-    "--runstatedir=/run"
-    "--sysconfdir=/etc"
-    "--with-session-socket-dir=/tmp"
-    "--with-system-pid-file=/run/dbus/pid"
-    "--with-system-socket=/run/dbus/system_bus_socket"
-    "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
-    "--with-systemduserunitdir=${placeholder "out"}/etc/systemd/user"
-  ]
-  ++ lib.optional (!x11Support) "--without-x"
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "--enable-apparmor"
-    "--enable-libaudit"
-  ]
-  ++ lib.optionals enableSystemd [ "SYSTEMCTL=${systemdMinimal}/bin/systemctl" ];
-
-  NIX_CFLAGS_LINK = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-Wl,--as-needed";
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  makeFlags = [
-    # Fix paths in XML catalog broken by mismatching build/install datadir.
-    "dtddir=${placeholder "out"}/share/xml/dbus-1"
-  ];
-
-  installFlags = [
-    "sysconfdir=${placeholder "out"}/etc"
-    "datadir=${placeholder "out"}/share"
-  ];
-
-  # it's executed from $lib by absolute path
-  postFixup = ''
-    moveToOutput bin/dbus-launch "$lib"
-    ln -s "$lib/bin/dbus-launch" "$out/bin/"
-  '';
-
-  passthru = {
-    dbus-launch = "${dbus.lib}/bin/dbus-launch";
-  };
-
-  meta = {
-    description = "Simple interprocess messaging system";
-    homepage = "https://www.freedesktop.org/wiki/Software/dbus/";
-    changelog = "https://gitlab.freedesktop.org/dbus/dbus/-/blob/dbus-${version}/NEWS";
-    license = lib.licenses.gpl2Plus; # most is also under AFL-2.1
-    teams = [ lib.teams.freedesktop ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/dbus/implement-getgrouplist.patch b/pkgs/development/libraries/dbus/implement-getgrouplist.patch
deleted file mode 100644
index e3a4a25cb720..000000000000
--- a/pkgs/development/libraries/dbus/implement-getgrouplist.patch
+++ /dev/null
@@ -1,108 +0,0 @@
-Compatibility patch for Illumos/Solaris and possibly other platforms.
-Implements getgrouplist when not provided by OS.
-Without it, only the user's primary group is used in authentication!
---- 	1970-01-01 00:00:00.000000000 +0000
-+++ dbus-1.6.8/dbus/getgrouplist.c	2013-02-28 13:10:51.081792722 +0000
-@@ -0,0 +1,89 @@
-+/*	$OpenBSD: getgrouplist.c,v 1.12 2005/08/08 08:05:34 espie Exp $ */
-+/*
-+ * Copyright (c) 1991, 1993
-+ *	The Regents of the University of California.  All rights reserved.
-+ *
-+ * Redistribution and use in source and binary forms, with or without
-+ * modification, are permitted provided that the following conditions
-+ * are met:
-+ * 1. Redistributions of source code must retain the above copyright
-+ *    notice, this list of conditions and the following disclaimer.
-+ * 2. Redistributions in binary form must reproduce the above copyright
-+ *    notice, this list of conditions and the following disclaimer in the
-+ *    documentation and/or other materials provided with the distribution.
-+ * 3. Neither the name of the University nor the names of its contributors
-+ *    may be used to endorse or promote products derived from this software
-+ *    without specific prior written permission.
-+ *
-+ * THIS SOFTWARE IS PROVIDED BY THE REGENTS AND CONTRIBUTORS ``AS IS'' AND
-+ * ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
-+ * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
-+ * ARE DISCLAIMED.  IN NO EVENT SHALL THE REGENTS OR CONTRIBUTORS BE LIABLE
-+ * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
-+ * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS
-+ * OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
-+ * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
-+ * LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY
-+ * OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF
-+ * SUCH DAMAGE.
-+ */
-+
-+/* OPENBSD ORIGINAL: lib/libc/gen/getgrouplist.c */
-+
-+/*
-+ * get credential
-+ */
-+#include <sys/types.h>
-+#include <string.h>
-+#include <unistd.h>
-+#include <grp.h>
-+
-+int
-+getgrouplist(const char *uname, gid_t agroup, gid_t *groups, int *grpcnt)
-+{
-+	struct group *grp;
-+	int i, ngroups;
-+	int ret, maxgroups;
-+	int bail;
-+
-+	ret = 0;
-+	ngroups = 0;
-+	maxgroups = *grpcnt;
-+
-+	/*
-+	 * install primary group
-+	 */
-+	if (ngroups >= maxgroups) {
-+		*grpcnt = ngroups;
-+		return (-1);
-+	}
-+	groups[ngroups++] = agroup;
-+
-+	/*
-+	 * Scan the group file to find additional groups.
-+	 */
-+	setgrent();
-+	while ((grp = getgrent())) {
-+		if (grp->gr_gid == agroup)
-+			continue;
-+		for (bail = 0, i = 0; bail == 0 && i < ngroups; i++)
-+			if (groups[i] == grp->gr_gid)
-+				bail = 1;
-+		if (bail)
-+			continue;
-+		for (i = 0; grp->gr_mem[i]; i++) {
-+			if (!strcmp(grp->gr_mem[i], uname)) {
-+				if (ngroups >= maxgroups) {
-+					ret = -1;
-+					goto out;
-+				}
-+				groups[ngroups++] = grp->gr_gid;
-+				break;
-+			}
-+		}
-+	}
-+out:
-+	endgrent();
-+	*grpcnt = ngroups;
-+	return (ret);
-+}
---- dbus-1.6.8/dbus/dbus-sysdeps-unix.c.orig	2013-02-28 13:08:52.171215237 +0000
-+++ dbus-1.6.8/dbus/dbus-sysdeps-unix.c	2013-02-28 13:13:52.224615146 +0000
-@@ -21,6 +21,10 @@
-  * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA
-  *
-  */
-+#ifndef HAVE_GETGROUPLIST
-+#include "getgrouplist.c"
-+#define HAVE_GETGROUPLIST
-+#endif
- 
- #include <config.h>
- 
diff --git a/pkgs/development/libraries/dbus/make-dbus-conf.nix b/pkgs/development/libraries/dbus/make-dbus-conf.nix
deleted file mode 100644
index 1b98e3db0376..000000000000
--- a/pkgs/development/libraries/dbus/make-dbus-conf.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  runCommand,
-  libxslt,
-  dbus,
-  findXMLCatalogs,
-  serviceDirectories ? [ ],
-  suidHelper ? "/var/setuid-wrappers/dbus-daemon-launch-helper",
-  apparmor ? "disabled", # one of enabled, disabled, required
-}:
-
-/*
-  DBus has two configuration parsers -- normal and "trivial", which is used
-  for suid helper. Unfortunately the latter doesn't support <include>
-  directive. That means that we can't just place our configuration to
-  *-local.conf -- it needs to be in the main configuration file.
-*/
-runCommand "dbus-1"
-  {
-    inherit serviceDirectories suidHelper apparmor;
-    preferLocalBuild = true;
-    allowSubstitutes = false;
-
-    nativeBuildInputs = [
-      libxslt.bin
-      findXMLCatalogs
-    ];
-
-    buildInputs = [
-      dbus.out
-    ];
-  }
-  ''
-    mkdir -p $out
-
-    xsltproc --nonet \
-      --stringparam serviceDirectories "$serviceDirectories" \
-      --stringparam suidHelper "$suidHelper" \
-      --stringparam apparmor "$apparmor" \
-      ${./make-system-conf.xsl} ${dbus}/share/dbus-1/system.conf \
-      > $out/system.conf
-    xsltproc --nonet \
-      --stringparam serviceDirectories "$serviceDirectories" \
-      --stringparam apparmor "$apparmor" \
-      ${./make-session-conf.xsl} ${dbus}/share/dbus-1/session.conf \
-      > $out/session.conf
-
-    # check if files are empty or only contain space characters
-    grep -q '[^[:space:]]' "$out/system.conf" || (echo "\"$out/system.conf\" was generated incorrectly and is empty, try building again." && exit 1)
-    grep -q '[^[:space:]]' "$out/session.conf" || (echo "\"$out/session.conf\" was generated incorrectly and is empty, try building again." && exit 1)
-  ''
diff --git a/pkgs/development/libraries/dbus/make-session-conf.xsl b/pkgs/development/libraries/dbus/make-session-conf.xsl
deleted file mode 100644
index a744905cdd39..000000000000
--- a/pkgs/development/libraries/dbus/make-session-conf.xsl
+++ /dev/null
@@ -1,36 +0,0 @@
-<?xml version="1.0"?>
-
-<!--
-  This script copies the original system.conf from the dbus
-  distribution, but sets paths from $serviceDirectories parameter
-  and suid helper from $suidHelper parameter.
--->
-
-<xsl:stylesheet version="1.0"
-                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-                xmlns:str="http://exslt.org/strings"
-                extension-element-prefixes="str"
-                >
-
-  <xsl:output method='xml' encoding="UTF-8" doctype-system="busconfig.dtd" />
-
-  <xsl:param name="serviceDirectories" />
-  <xsl:param name="apparmor" />
-
-  <xsl:template match="/busconfig">
-    <busconfig>
-      <!-- We leave <standard_session_servicedirs/> because it includes XDG dirs and therefore user Nix profile. -->
-      <xsl:copy-of select="child::node()[name() != 'include' and name() != 'servicedir' and name() != 'includedir']" />
-
-      <!-- configure AppArmor -->
-      <apparmor mode="{$apparmor}"/>
-
-      <xsl:for-each select="str:tokenize($serviceDirectories)">
-        <servicedir><xsl:value-of select="." />/share/dbus-1/services</servicedir>
-        <includedir><xsl:value-of select="." />/etc/dbus-1/session.d</includedir>
-        <includedir><xsl:value-of select="." />/share/dbus-1/session.d</includedir>
-      </xsl:for-each>
-    </busconfig>
-  </xsl:template>
-
-</xsl:stylesheet>
diff --git a/pkgs/development/libraries/dbus/make-system-conf.xsl b/pkgs/development/libraries/dbus/make-system-conf.xsl
deleted file mode 100644
index 06233e764e16..000000000000
--- a/pkgs/development/libraries/dbus/make-system-conf.xsl
+++ /dev/null
@@ -1,39 +0,0 @@
-<?xml version="1.0"?>
-
-<!--
-  This script copies the original system.conf from the dbus
-  distribution, but sets paths from $serviceDirectories parameter
-  and suid helper from $suidHelper parameter.
--->
-
-<xsl:stylesheet version="1.0"
-                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-                xmlns:str="http://exslt.org/strings"
-                extension-element-prefixes="str"
-                >
-
-  <xsl:output method='xml' encoding="UTF-8" doctype-system="busconfig.dtd" />
-
-  <xsl:param name="serviceDirectories" />
-  <xsl:param name="suidHelper" />
-  <xsl:param name="apparmor" />
-
-  <xsl:template match="/busconfig">
-    <busconfig>
-      <xsl:copy-of select="child::node()[name() != 'include' and name() != 'standard_system_servicedirs' and name() != 'servicehelper' and name() != 'servicedir' and name() != 'includedir']" />
-
-      <!-- configure AppArmor -->
-      <apparmor mode="{$apparmor}"/>
-
-      <!-- set suid helper -->
-      <servicehelper><xsl:value-of select="$suidHelper" /></servicehelper>
-
-      <xsl:for-each select="str:tokenize($serviceDirectories)">
-        <servicedir><xsl:value-of select="." />/share/dbus-1/system-services</servicedir>
-        <includedir><xsl:value-of select="." />/etc/dbus-1/system.d</includedir>
-        <includedir><xsl:value-of select="." />/share/dbus-1/system.d</includedir>
-      </xsl:for-each>
-    </busconfig>
-  </xsl:template>
-
-</xsl:stylesheet>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ee0cd31a74e..a0614a500516 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6682,10 +6682,6 @@ with pkgs;
   db60 = callPackage ../development/libraries/db/db-6.0.nix { };
   db62 = callPackage ../development/libraries/db/db-6.2.nix { };
 
-  dbus = callPackage ../development/libraries/dbus { };
-
-  makeDBusConf = callPackage ../development/libraries/dbus/make-dbus-conf.nix { };
-
   draco = callPackage ../development/libraries/draco {
     tinygltf = callPackage ../development/libraries/draco/tinygltf.nix { };
   };
