From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openbsd: 7.9 -> 8.0
Date: Thu, 26 Nov 2026 05:24:40 +0000
Message-ID: <593447.patch.5f4f5847d021@nixpkgs.nixlore.dev>
In-Reply-To: <593447@nixpkgs.nixlore.dev>
References: <593447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593447/commits/5f4f5847d0215c34d8781e1c25811744045e882e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh the boot-phase patch and syslogd paths for the 8.0 tree, and
point compiler-rt at the OpenBSD bootstrap headers.

Assisted-by: Codex (GPT-6.1-Sol)
(cherry picked from commit e45c6a6b0046383db15fc76e9916b7d3b206b222)
---
 .../llvm/common/compiler-rt/default.nix       | 11 ++--
 pkgs/os-specific/bsd/openbsd/default.nix      |  2 +-
 .../bsd/openbsd/pkgs/rc/boot-phases.patch     | 50 +++++++++----------
 pkgs/os-specific/bsd/openbsd/pkgs/source.nix  |  2 +-
 pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix | 12 ++++-
 5 files changed, 46 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 941e73787e42..e98a672d0825 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -14,6 +14,7 @@
   libcxx,
   linuxHeaders,
   freebsd,
+  openbsd,
 
   # Some platforms have switched to using compiler-rt, but still want a
   # libgcc.a for ABI compat purposes. The use case would be old code that
@@ -162,6 +163,10 @@ stdenv.mkDerivation (finalAttrs: {
         # wrong, or perhaps there is a way to provide an assert.h.
         "-Wno-error=implicit-function-declaration"
       ]
+      ++ lib.optionals (!haveLibc && stdenv.hostPlatform.isOpenBSD) [
+        # Bootstrap headers must not propagate into libc++ consumers through pkgsStatic.
+        "-idirafter ${lib.getDev openbsd.include}/include"
+      ]
     );
 
     # Work around clang’s trying to invoke unprefixed-ld on Darwin when `-target` is passed.
@@ -296,10 +301,10 @@ stdenv.mkDerivation (finalAttrs: {
             substituteInPlace lib/builtins/cpu_model/aarch64.c \
               --replace-fail "#elif defined(__linux__)" "#elif defined(__linux__) && __has_include(<sys/auxv.h>)"
           ''
-      + (lib.optionalString (!stdenv.hostPlatform.isFreeBSD)
-        # On FreeBSD, assert/static_assert are macros and allowing them to be implicitly declared causes link errors.
+      + (lib.optionalString (!(stdenv.hostPlatform.isFreeBSD || stdenv.hostPlatform.isOpenBSD))
+        # On FreeBSD and OpenBSD, assert/static_assert are macros and allowing them to be implicitly declared causes link errors.
         # see description above for why we're nuking assert.h normally but that doesn't work here.
-        # instead, we add the freebsd.include dependency explicitly
+        # instead, we add the freebsd.include or openbsd.include dependency explicitly
         ''
           substituteInPlace lib/builtins/clear_cache.c \
             --replace-fail "#include <assert.h>" ""
diff --git a/pkgs/os-specific/bsd/openbsd/default.nix b/pkgs/os-specific/bsd/openbsd/default.nix
index c49f1b3e807a..2c9dc92e24ab 100644
--- a/pkgs/os-specific/bsd/openbsd/default.nix
+++ b/pkgs/os-specific/bsd/openbsd/default.nix
@@ -20,7 +20,7 @@ makeScopeWithSplicing' {
       directory = ./pkgs;
     }
     // {
-      version = "7.9";
+      version = "8.0";
 
       stdenvLibcMinimal = stdenvNoLibc.override (old: {
         cc = old.cc.override {
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/rc/boot-phases.patch b/pkgs/os-specific/bsd/openbsd/pkgs/rc/boot-phases.patch
index 4c8fbaa98bb1..d46415c12dbf 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/rc/boot-phases.patch
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/rc/boot-phases.patch
@@ -9,18 +9,18 @@ nix-based system, for example, re-linking code objects and setting PATH.
 diff --git a/etc/rc b/etc/rc
 --- a/etc/rc
 +++ b/etc/rc
-@@ -9,6 +9,10 @@ set +o sh
+@@ -8,6 +8,10 @@
+ set +o sh
  
  # Subroutines (have to come first).
- 
++
 +daemon_phase() {
 +	. /etc/rc.order/$1
 +}
-+
+ 
  # Strip in- and whole-line comments from a file.
  # Strip leading and trailing whitespace if IFS is set.
- # Usage: stripcom /path/to/file
-@@ -359,7 +363,6 @@ trap : 3	# Shouldn't be needed.
+@@ -370,7 +374,6 @@
  
  export HOME=/
  export INRC=1
@@ -28,7 +28,7 @@ diff --git a/etc/rc b/etc/rc
  
  # /etc/myname contains my symbolic name.
  if [[ -f /etc/myname ]]; then
-@@ -431,17 +434,12 @@ fi
+@@ -442,17 +445,12 @@
  # From now on, allow user to interrupt (^C) the boot process.
  trap "echo 'Boot interrupted.'; exit 1" 3
  
@@ -46,19 +46,20 @@ diff --git a/etc/rc b/etc/rc
  
  rm -f /fastboot
  
-@@ -503,9 +501,9 @@ mount -s /var >/dev/null 2>&1		# cannot be on NFS
- mount -s /var/log >/dev/null 2>&1	# cannot be on NFS
- mount -s /usr >/dev/null 2>&1		# if NFS, fstab must use IP address
+@@ -532,9 +530,9 @@
+     }
+ } ) 2>/dev/null
  
 -reorder_libs 2>&1 |&
-+daemon_phase 10
- 
+-
 -start_daemon slaacd dhcpleased resolvd >/dev/null 2>&1
++daemon_phase 10
++
 +daemon_phase 20
  
  echo 'starting network'
  
-@@ -515,12 +513,10 @@ ifconfig -g carp carpdemote 128
+@@ -544,11 +542,9 @@
  
  sh /etc/netstart
  
@@ -66,23 +67,22 @@ diff --git a/etc/rc b/etc/rc
 +daemon_phase 30
  
  store_random
- 
--wait_reorder_libs
 -
+-wait_reorder_libs
+ 
  # Load pf rules and bring up pfsync interface.
  if [[ $pf != NO ]]; then
- 	if [[ -f /etc/pf.conf ]]; then
-@@ -541,8 +537,7 @@ dmesg >/var/run/dmesg.boot
+@@ -571,8 +567,7 @@
  make_keys
  
  echo -n 'starting early daemons:'
 -start_daemon syslogd ldattach bpflogd pflogd nsd unbound ntpd
--start_daemon iscsid isakmpd iked sasyncd ldapd npppd
+-start_daemon lldpd iscsid isakmpd iked sasyncd ldapd npppd
 +daemon_phase 40
  echo '.'
  
  # Load IPsec rules.
-@@ -551,11 +545,7 @@ if [[ $ipsec != NO && -f /etc/ipsec.conf ]]; then
+@@ -581,11 +576,7 @@
  fi
  
  echo -n 'starting RPC daemons:'
@@ -95,7 +95,7 @@ diff --git a/etc/rc b/etc/rc
  echo '.'
  
  # Check and mount remaining file systems and enable additional swap.
-@@ -648,43 +637,24 @@ echo 'preserving editor files.'; /usr/libexec/vi.recover
+@@ -669,30 +660,15 @@
  run_upgrade_script sysmerge
  
  echo -n 'starting network daemons:'
@@ -103,7 +103,7 @@ diff --git a/etc/rc b/etc/rc
 -start_daemon relayd dhcpd dhcrelay mrouted dvmrpd radiusd eigrpd route6d
 -start_daemon dhcp6leased rad hostapd lpd smtpd slowcgi bgplgd httpd ftpd
 -start_daemon ftpproxy ftpproxy6 tftpd tftpproxy identd inetd rarpd bootparamd
--start_daemon rbootd mopd vmd spamd spamlogd sndiod
+-start_daemon rbootd mopd vmd spamd spamlogd sndiod rtrd
 +daemon_phase 60
  echo '.'
  
@@ -124,22 +124,22 @@ diff --git a/etc/rc b/etc/rc
 -fi
 -
  [[ -f /etc/rc.local ]] && sh /etc/rc.local
- 
-+daemon_phase 70
 +
++daemon_phase 70
+ 
  # Disable carp interlock.
  ifconfig -g carp -carpdemote 128
- 
+@@ -700,12 +676,8 @@
  mixerctl_conf
  
  echo -n 'starting local daemons:'
 -start_daemon apmd sensorsd hotplugd watchdogd cron wsmoused xenodm
 +daemon_phase 80
  echo '.'
- 
+-
 -# Re-link the kernel, placing the objects in a random order.
 -# Replace current with relinked kernel and inform root about it.
 -/usr/libexec/reorder_kernel &
--
+ 
  date
  exit 0
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/source.nix b/pkgs/os-specific/bsd/openbsd/pkgs/source.nix
index e770df9ce9fd..7c1c2462a67b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/source.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/source.nix
@@ -8,5 +8,5 @@ fetchcvs {
   cvsRoot = "anoncvs@anoncvs.fr.openbsd.org/cvs";
   module = "src";
   tag = "OPENBSD_${lib.replaceStrings [ "." ] [ "_" ] version}_BASE";
-  sha256 = "sha256-n6pkgjCvqAGpZzLZnsO8FT7HMtBH3i7SLfhFBqQ9jmE=";
+  sha256 = "sha256-bA2o0Bco+AsJr3RON8WTzjd0E+hyObNEv0VNzMsr99k=";
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
index 340b08adba33..291303aceb94 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
@@ -12,6 +12,16 @@ mkDerivation {
   ];
 
   postPatch = ''
-    sed -i /DPADD/d $BSDSRCDIR/usr.sbin/syslogd/Makefile
+    sed -i /DPADD/d $BSDSRCDIR/usr.sbin/syslogd/syslogd/Makefile
+
+    # NetBSD make otherwise mistakes the source directories for built executables.
+    for program in syslogd syslogd-parent; do
+      echo ".NOPATH: $program" >> "$BSDSRCDIR/usr.sbin/syslogd/$program/Makefile"
+    done
+
+    # The daemon and its privileged parent are both installed in $out/bin.
+    substituteInPlace "$BSDSRCDIR/usr.sbin/syslogd/privsep.c" \
+      --replace-fail '"/sbin/syslogd"' '"/bin/syslogd"' \
+      --replace-fail '"/libexec/syslogd-parent"' '"/bin/syslogd-parent"'
   '';
 }
