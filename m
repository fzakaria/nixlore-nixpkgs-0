From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {firehol,iprange}: move to by-name
Date: Sat, 30 May 2026 18:20:41 +0000
Message-ID: <526064.patch.04f868cd213e@nixpkgs.nixlore.dev>
In-Reply-To: <526064@nixpkgs.nixlore.dev>
References: <526064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526064/commits/04f868cd213ed3f910f04eb193c49e0ff52b2f1f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 76fa7a983c807c4d5cfb631d17bfaa2eb515fadf)
---
 .../networking/firehol/default.nix            | 90 -------------------
 .../networking/firehol/firehol-ping6.patch    | 29 ------
 .../firehol/firehol-sysconfdir.patch          |  5 --
 .../firehol/firehol-uname-command.patch       | 11 ---
 .../networking/firehol/iprange.nix            | 38 --------
 pkgs/by-name/fi/firehol/firehol-ping6.patch   | 29 ++++++
 .../fi/firehol/firehol-sysconfdir.patch       |  5 ++
 .../fi/firehol/firehol-uname-command.patch    | 11 +++
 pkgs/by-name/fi/firehol/package.nix           | 90 +++++++++++++++++++
 pkgs/by-name/ip/iprange/package.nix           | 38 ++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 11 files changed, 173 insertions(+), 177 deletions(-)
 delete mode 100644 pkgs/applications/networking/firehol/default.nix
 delete mode 100644 pkgs/applications/networking/firehol/firehol-ping6.patch
 delete mode 100644 pkgs/applications/networking/firehol/firehol-sysconfdir.patch
 delete mode 100644 pkgs/applications/networking/firehol/firehol-uname-command.patch
 delete mode 100644 pkgs/applications/networking/firehol/iprange.nix
 create mode 100644 pkgs/by-name/fi/firehol/firehol-ping6.patch
 create mode 100644 pkgs/by-name/fi/firehol/firehol-sysconfdir.patch
 create mode 100644 pkgs/by-name/fi/firehol/firehol-uname-command.patch
 create mode 100644 pkgs/by-name/fi/firehol/package.nix
 create mode 100644 pkgs/by-name/ip/iprange/package.nix

diff --git a/pkgs/applications/networking/firehol/default.nix b/pkgs/applications/networking/firehol/default.nix
deleted file mode 100644
index d70929cada41..000000000000
--- a/pkgs/applications/networking/firehol/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  curl,
-  iprange,
-  iproute2,
-  iptables,
-  iputils,
-  kmod,
-  net-tools,
-  procps,
-  tcpdump,
-  traceroute,
-  util-linux,
-  whois,
-
-  # If true, just install FireQOS without FireHOL
-  onlyQOS ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "firehol";
-  version = "3.1.8";
-
-  src = fetchFromGitHub {
-    owner = "firehol";
-    repo = "firehol";
-    rev = "v${version}";
-    sha256 = "sha256-6O3AoQs7Qzcin8VXQgJfCVsNOI74H6fE1DgqdY+e4bA=";
-  };
-
-  patches = [
-    # configure tries to determine if `ping6` or the newer, combined
-    # `ping` is installed by using `ping -6` which would fail.
-    ./firehol-ping6.patch
-
-    # put firehol config files in /etc/firehol (not $out/etc/firehol)
-    # to avoid error on startup, see #35114
-    ./firehol-sysconfdir.patch
-
-    # we must quote "$UNAME_CMD", or the dash in
-    # /nix/store/...-coreutils-.../bin/uname will be interpreted as
-    # IFS -> error. this might be considered an upstream bug but only
-    # appears when there are dashes in the command path
-    ./firehol-uname-command.patch
-  ];
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    curl
-    iprange
-    iproute2
-    iptables
-    iputils
-    kmod
-    net-tools
-    procps
-    tcpdump
-    traceroute
-    util-linux
-    whois
-  ];
-
-  preConfigure = "./autogen.sh";
-  configureFlags = [
-    "--localstatedir=/var"
-    "--disable-doc"
-    "--disable-man"
-    "--disable-update-ipsets"
-  ]
-  ++ lib.optionals onlyQOS [ "--disable-firehol" ];
-
-  meta = {
-    description = "Firewall for humans";
-    longDescription = ''
-      FireHOL, an iptables stateful packet filtering firewall for humans!
-      FireQOS, a TC based bandwidth shaper for humans!
-    '';
-    homepage = "https://firehol.org/";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/networking/firehol/firehol-ping6.patch b/pkgs/applications/networking/firehol/firehol-ping6.patch
deleted file mode 100644
index 7e06e503ef6f..000000000000
--- a/pkgs/applications/networking/firehol/firehol-ping6.patch
+++ /dev/null
@@ -1,29 +0,0 @@
---- a/m4/ax_check_ping_ipv6.m4
-+++ b/m4/ax_check_ping_ipv6.m4
-@@ -42,16 +42,16 @@ AC_DEFUN([AX_CHECK_PING_IPV6],
-
-     AC_CACHE_CHECK([whether ]PING[ has working -6 option], [ac_cv_ping_6_opt],
-     [
--        ac_cv_ping_6_opt=no
--        if test -n "$PING"; then
--            echo "Trying '$PING -6 -c 1 ::1'" >&AS_MESSAGE_LOG_FD
--            $PING -6 -c 1 ::1 > conftest.out 2>&1
--            if test "$?" = 0; then
--                ac_cv_ping_6_opt=yes
--            fi
--            cat conftest.out >&AS_MESSAGE_LOG_FD
--            rm -f conftest.out
--        fi
-+        ac_cv_ping_6_opt=yes
-+        #if test -n "$PING"; then
-+        #    echo "Trying '$PING -6 -c 1 ::1'" >&AS_MESSAGE_LOG_FD
-+        #    $PING -6 -c 1 ::1 > conftest.out 2>&1
-+        #    if test "$?" = 0; then
-+        #        ac_cv_ping_6_opt=yes
-+        #    fi
-+        #    cat conftest.out >&AS_MESSAGE_LOG_FD
-+        #    rm -f conftest.out
-+        #fi
-     ])
-
-     AS_IF([test "x$ac_cv_ping_6_opt" = "xyes"],[
diff --git a/pkgs/applications/networking/firehol/firehol-sysconfdir.patch b/pkgs/applications/networking/firehol/firehol-sysconfdir.patch
deleted file mode 100644
index c541dd585acc..000000000000
--- a/pkgs/applications/networking/firehol/firehol-sysconfdir.patch
+++ /dev/null
@@ -1,5 +0,0 @@
---- a/sbin/install.config.in.in
-+++ b/sbin/install.config.in.in
-@@ -4,1 +4,1 @@
--SYSCONFDIR="@sysconfdir_POST@"
-+SYSCONFDIR="/etc"
diff --git a/pkgs/applications/networking/firehol/firehol-uname-command.patch b/pkgs/applications/networking/firehol/firehol-uname-command.patch
deleted file mode 100644
index 92ab4cd93214..000000000000
--- a/pkgs/applications/networking/firehol/firehol-uname-command.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/sbin/firehol
-+++ b/sbin/firehol
-@@ -10295,7 +10295,7 @@
- 	kmaj=$1
- 	kmin=$2
-
--	set -- $($UNAME_CMD -r)
-+	set -- $("$UNAME_CMD" -r)
- 	eval $kmaj=\$1 $kmin=\$2
- }
- kernel_maj_min KERNELMAJ KERNELMIN
diff --git a/pkgs/applications/networking/firehol/iprange.nix b/pkgs/applications/networking/firehol/iprange.nix
deleted file mode 100644
index be730bfed9ca..000000000000
--- a/pkgs/applications/networking/firehol/iprange.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoreconfHook,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "iprange";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "firehol";
-    repo = "iprange";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/rNM/5SmqpNX/yM/9EZdRYsXxgbPLp7+SL/RDtKo3+0=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  configureFlags = [ "--disable-man" ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  doInstallCheck = true;
-
-  versionCheckProgramArg = [ "--version" ];
-
-  meta = {
-    description = "Manage IP ranges";
-    homepage = "https://github.com/firehol/iprange";
-    changelog = "https://github.com/firehol/iprange/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    mainProgram = "iprange";
-  };
-})
diff --git a/pkgs/by-name/fi/firehol/firehol-ping6.patch b/pkgs/by-name/fi/firehol/firehol-ping6.patch
new file mode 100644
index 000000000000..7e06e503ef6f
--- /dev/null
+++ b/pkgs/by-name/fi/firehol/firehol-ping6.patch
@@ -0,0 +1,29 @@
+--- a/m4/ax_check_ping_ipv6.m4
++++ b/m4/ax_check_ping_ipv6.m4
+@@ -42,16 +42,16 @@ AC_DEFUN([AX_CHECK_PING_IPV6],
+
+     AC_CACHE_CHECK([whether ]PING[ has working -6 option], [ac_cv_ping_6_opt],
+     [
+-        ac_cv_ping_6_opt=no
+-        if test -n "$PING"; then
+-            echo "Trying '$PING -6 -c 1 ::1'" >&AS_MESSAGE_LOG_FD
+-            $PING -6 -c 1 ::1 > conftest.out 2>&1
+-            if test "$?" = 0; then
+-                ac_cv_ping_6_opt=yes
+-            fi
+-            cat conftest.out >&AS_MESSAGE_LOG_FD
+-            rm -f conftest.out
+-        fi
++        ac_cv_ping_6_opt=yes
++        #if test -n "$PING"; then
++        #    echo "Trying '$PING -6 -c 1 ::1'" >&AS_MESSAGE_LOG_FD
++        #    $PING -6 -c 1 ::1 > conftest.out 2>&1
++        #    if test "$?" = 0; then
++        #        ac_cv_ping_6_opt=yes
++        #    fi
++        #    cat conftest.out >&AS_MESSAGE_LOG_FD
++        #    rm -f conftest.out
++        #fi
+     ])
+
+     AS_IF([test "x$ac_cv_ping_6_opt" = "xyes"],[
diff --git a/pkgs/by-name/fi/firehol/firehol-sysconfdir.patch b/pkgs/by-name/fi/firehol/firehol-sysconfdir.patch
new file mode 100644
index 000000000000..c541dd585acc
--- /dev/null
+++ b/pkgs/by-name/fi/firehol/firehol-sysconfdir.patch
@@ -0,0 +1,5 @@
+--- a/sbin/install.config.in.in
++++ b/sbin/install.config.in.in
+@@ -4,1 +4,1 @@
+-SYSCONFDIR="@sysconfdir_POST@"
++SYSCONFDIR="/etc"
diff --git a/pkgs/by-name/fi/firehol/firehol-uname-command.patch b/pkgs/by-name/fi/firehol/firehol-uname-command.patch
new file mode 100644
index 000000000000..92ab4cd93214
--- /dev/null
+++ b/pkgs/by-name/fi/firehol/firehol-uname-command.patch
@@ -0,0 +1,11 @@
+--- a/sbin/firehol
++++ b/sbin/firehol
+@@ -10295,7 +10295,7 @@
+ 	kmaj=$1
+ 	kmin=$2
+
+-	set -- $($UNAME_CMD -r)
++	set -- $("$UNAME_CMD" -r)
+ 	eval $kmaj=\$1 $kmin=\$2
+ }
+ kernel_maj_min KERNELMAJ KERNELMIN
diff --git a/pkgs/by-name/fi/firehol/package.nix b/pkgs/by-name/fi/firehol/package.nix
new file mode 100644
index 000000000000..d70929cada41
--- /dev/null
+++ b/pkgs/by-name/fi/firehol/package.nix
@@ -0,0 +1,90 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  curl,
+  iprange,
+  iproute2,
+  iptables,
+  iputils,
+  kmod,
+  net-tools,
+  procps,
+  tcpdump,
+  traceroute,
+  util-linux,
+  whois,
+
+  # If true, just install FireQOS without FireHOL
+  onlyQOS ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "firehol";
+  version = "3.1.8";
+
+  src = fetchFromGitHub {
+    owner = "firehol";
+    repo = "firehol";
+    rev = "v${version}";
+    sha256 = "sha256-6O3AoQs7Qzcin8VXQgJfCVsNOI74H6fE1DgqdY+e4bA=";
+  };
+
+  patches = [
+    # configure tries to determine if `ping6` or the newer, combined
+    # `ping` is installed by using `ping -6` which would fail.
+    ./firehol-ping6.patch
+
+    # put firehol config files in /etc/firehol (not $out/etc/firehol)
+    # to avoid error on startup, see #35114
+    ./firehol-sysconfdir.patch
+
+    # we must quote "$UNAME_CMD", or the dash in
+    # /nix/store/...-coreutils-.../bin/uname will be interpreted as
+    # IFS -> error. this might be considered an upstream bug but only
+    # appears when there are dashes in the command path
+    ./firehol-uname-command.patch
+  ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+  ];
+  buildInputs = [
+    curl
+    iprange
+    iproute2
+    iptables
+    iputils
+    kmod
+    net-tools
+    procps
+    tcpdump
+    traceroute
+    util-linux
+    whois
+  ];
+
+  preConfigure = "./autogen.sh";
+  configureFlags = [
+    "--localstatedir=/var"
+    "--disable-doc"
+    "--disable-man"
+    "--disable-update-ipsets"
+  ]
+  ++ lib.optionals onlyQOS [ "--disable-firehol" ];
+
+  meta = {
+    description = "Firewall for humans";
+    longDescription = ''
+      FireHOL, an iptables stateful packet filtering firewall for humans!
+      FireQOS, a TC based bandwidth shaper for humans!
+    '';
+    homepage = "https://firehol.org/";
+    license = lib.licenses.gpl2;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/ip/iprange/package.nix b/pkgs/by-name/ip/iprange/package.nix
new file mode 100644
index 000000000000..be730bfed9ca
--- /dev/null
+++ b/pkgs/by-name/ip/iprange/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iprange";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "firehol";
+    repo = "iprange";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/rNM/5SmqpNX/yM/9EZdRYsXxgbPLp7+SL/RDtKo3+0=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  configureFlags = [ "--disable-man" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "Manage IP ranges";
+    homepage = "https://github.com/firehol/iprange";
+    changelog = "https://github.com/firehol/iprange/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    mainProgram = "iprange";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c79d5a2ad648..40692dabdef1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2220,10 +2220,6 @@ with pkgs;
     buildProduct = "daemon";
   };
 
-  iprange = callPackage ../applications/networking/firehol/iprange.nix { };
-
-  firehol = callPackage ../applications/networking/firehol { };
-
   fluentd = callPackage ../tools/misc/fluentd { };
 
   fpm = callPackage ../tools/package-management/fpm { };
