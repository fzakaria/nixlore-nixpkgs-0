From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for system tools
Date: Sat, 03 Oct 2026 13:44:08 +0000
Message-ID: <569818.patch.add782aa8982@nixpkgs.nixlore.dev>
In-Reply-To: <569818@nixpkgs.nixlore.dev>
References: <569818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569818/commits/add782aa898231e3a726d21dc771e119212111fb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-zfs/package.nix            |  4 ++--
 pkgs/by-name/co/cockpit/package.nix                | 10 +++++-----
 pkgs/by-name/dn/dnf5/package.nix                   |  4 ++--
 pkgs/by-name/f3/f3/package.nix                     |  4 ++--
 pkgs/by-name/ni/nixseparatedebuginfod2/package.nix |  4 ++--
 pkgs/by-name/sy/systemd-bootchart/package.nix      |  4 ++--
 6 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
index 4599d759083e..7b533110ef35 100644
--- a/pkgs/by-name/co/cockpit-zfs/package.nix
+++ b/pkgs/by-name/co/cockpit-zfs/package.nix
@@ -21,7 +21,7 @@
   smartmontools,
   stdenv,
   su,
-  systemd,
+  systemdLibs,
   util-linux,
   yarn-berry,
   zfs,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     shadow
     smartmontools
     su
-    systemd
+    systemdLibs
     util-linux
     zfs
     cockpit.passthru.python3Packages.pyudev
diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index f4149ce9f4e3..e0ceafe6f5bc 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -37,7 +37,7 @@
   python3Packages,
   removeReferencesTo,
   sscg,
-  systemd,
+  systemdLibs,
   udev,
   util-linux,
   xmlto,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3Packages.setuptools
     removeReferencesTo
-    systemd
+    systemdLibs
     xmlto
   ];
 
@@ -224,7 +224,7 @@ stdenv.mkDerivation (finalAttrs: {
 
 
     substituteInPlace $out/${python3Packages.python.sitePackages}/cockpit/_vendor/systemd_ctypes/libsystemd.py \
-      --replace-warn libsystemd.so.0 ${systemd}/lib/libsystemd.so.0
+      --replace-warn libsystemd.so.0 ${systemdLibs}/lib/libsystemd.so.0
 
     substituteInPlace $out/share/polkit-1/actions/org.cockpit-project.cockpit-bridge.policy \
       --replace-fail /usr $out
@@ -250,7 +250,7 @@ stdenv.mkDerivation (finalAttrs: {
       -t ${lib.getDev stdenv.cc.libc} \
       -t ${lib.getDev glib} \
       -t ${lib.getDev json-glib} \
-      -t ${lib.getDev systemd} \
+      -t ${lib.getDev systemdLibs} \
       -t ${lib.getDev gnutls} \
       -t ${lib.getDev krb5} \
       "$out/lib/security/pam_ssh_add.so" \
@@ -268,7 +268,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getDev stdenv.cc.libc)
     (lib.getDev glib)
     (lib.getDev json-glib)
-    (lib.getDev systemd)
+    (lib.getDev systemdLibs)
     (lib.getDev gnutls)
     (lib.getDev krb5)
   ];
diff --git a/pkgs/by-name/dn/dnf5/package.nix b/pkgs/by-name/dn/dnf5/package.nix
index 800eceff9876..1bdc2da5b17e 100644
--- a/pkgs/by-name/dn/dnf5/package.nix
+++ b/pkgs/by-name/dn/dnf5/package.nix
@@ -28,7 +28,7 @@
   sdbus-cpp_2,
   sphinx,
   sqlite,
-  systemd,
+  systemdLibs,
   versionCheckHook,
   toml11,
   zchunk,
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     rpm
     sdbus-cpp_2
     sqlite
-    systemd
+    systemdLibs
     toml11
     zchunk
   ];
diff --git a/pkgs/by-name/f3/f3/package.nix b/pkgs/by-name/f3/f3/package.nix
index 653036e6f28c..2ce7af9cc928 100644
--- a/pkgs/by-name/f3/f3/package.nix
+++ b/pkgs/by-name/f3/f3/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   parted,
-  systemd,
+  systemdLibs,
   argp-standalone,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      systemd
+      systemdLibs
       parted
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ argp-standalone ];
diff --git a/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix b/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
index 7167ef92dd03..a53b7fcd87fa 100644
--- a/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
+++ b/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
@@ -10,7 +10,7 @@
   elfutils,
   nix,
   nixosTests,
-  systemd,
+  systemdLibs,
   util-linux,
   cacert,
 }:
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    systemd
+    systemdLibs
   ];
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/sy/systemd-bootchart/package.nix b/pkgs/by-name/sy/systemd-bootchart/package.nix
index 5f3a88573858..8bd68bd30052 100644
--- a/pkgs/by-name/sy/systemd-bootchart/package.nix
+++ b/pkgs/by-name/sy/systemd-bootchart/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  systemd,
+  systemdLibs,
   libxslt,
   docbook_xsl,
   docbook_xml_dtd_45,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
   ];
 
   configureFlags = [
