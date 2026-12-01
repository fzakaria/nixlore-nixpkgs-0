From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/87] libvirt: remove unneeded inputs
Date: Tue, 01 Dec 2026 15:28:17 +0000
Message-ID: <596149.patch.d393c8ed38b9@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/d393c8ed38b98ce4c014f233b2efc7c7238e4886
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of these are used by libvirt 12.7.0:

- dbus: there is no libdbus dependency, libvirt uses GDBus from glib.
  The dbus-daemon substitution has been a silent no-op since [0]
  (v9.4.0). It used --replace instead of --replace-fail, which is why
  it never failed the build.
- numad: never a build dependency, WITH_NUMAD only depends on numactl.
  numad is invoked by name at runtime and stays in binPath.
- bridge-utils: brctl is not invoked anywhere, only the kernel BRCTL_*
  ioctl constants are used.
- perlPackages.XMLXPath: no Perl script uses XML::XPath.
- gmp: not referenced at all.

[0]: https://gitlab.com/libvirt/libvirt/-/commit/4400f63636fc279350ec9d8461772d0229dffe85

Assisted-by: Codex:GPT-5.6-Terra

On-behalf-of: SAP philipp.schuster@sap.com
Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 pkgs/by-name/li/libvirt/package.nix | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index cbca805325e9..49d961067e82 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -2,11 +2,9 @@
   lib,
   bash,
   bash-completion,
-  bridge-utils,
   coreutils,
   curl,
   darwin,
-  dbus,
   dnsmasq,
   docutils,
   fetchFromGitLab,
@@ -26,7 +24,6 @@
   openssh,
   passt,
   perl,
-  perlPackages,
   polkit,
   pkg-config,
   pmutils,
@@ -61,7 +58,6 @@
   util-linux ? null,
 
   # Darwin
-  gmp,
   libiconv,
   qemu,
 
@@ -86,7 +82,6 @@ let
       dnsmasq
     ]
     ++ lib.optionals isLinux [
-      bridge-utils
       dmidecode
       dnsmasq
       iproute2
@@ -154,10 +149,6 @@ stdenv.mkDerivation rec {
     done
 
   ''
-  + ''
-    substituteInPlace meson.build \
-      --replace "'dbus-daemon'," "'${lib.getBin dbus}/bin/dbus-daemon',"
-  ''
   + lib.optionalString isLinux ''
     sed -i 's,define PARTED "parted",define PARTED "${parted}/bin/parted",' \
       src/storage/storage_backend_disk.c \
@@ -212,7 +203,6 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     perl
-    perlPackages.XMLXPath
   ]
   ++ lib.optional (!isDarwin) rpcsvc-proto
   # NOTE: needed for rpcgen
@@ -222,7 +212,6 @@ stdenv.mkDerivation rec {
     bash
     bash-completion
     curl
-    dbus
     glib
     gnutls
     libpcap
@@ -244,15 +233,11 @@ stdenv.mkDerivation rec {
     libtirpc
     lvm2
     numactl
-    numad
     parted
     systemd
     util-linux
   ]
-  ++ lib.optionals isDarwin [
-    gmp
-    libiconv
-  ]
+  ++ lib.optionals isDarwin [ libiconv ]
   ++ lib.optionals enableCeph [ ceph ]
   ++ lib.optionals enableGlusterfs [ glusterfs ]
   ++ lib.optionals enableIscsi [
