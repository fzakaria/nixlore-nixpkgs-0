From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/87] libvirt: move optional packages out of the option group
Date: Tue, 01 Dec 2026 15:28:21 +0000
Message-ID: <596149.patch.8e8bcd23ca61@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/8e8bcd23ca61f92ccfb3825f8058b093f6e9c736
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option group mixed the enable* toggles with the packages they pull
in, so those packages were the only dependencies not covered by the
grouping introduced in the previous commit.

On-behalf-of: SAP philipp.schuster@sap.com
Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 pkgs/by-name/li/libvirt/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 4cf168587c92..fd251c221873 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -18,6 +18,7 @@
   glib,
   gnutls,
   json_c,
+  libiscsi,
   libpcap,
   libssh2,
   libtasn1,
@@ -26,6 +27,7 @@
   makeWrapper,
   meson,
   ninja,
+  openiscsi,
   perl,
   pkg-config,
   python3,
@@ -36,7 +38,9 @@
   acl ? null,
   attr ? null,
   audit ? null,
+  ceph,
   fuse3 ? null,
+  glusterfs,
   libapparmor ? null,
   libcap_ng ? null,
   libnl ? null,
@@ -47,6 +51,8 @@
   parted ? null,
   systemd ? null,
   util-linux ? null,
+  xen,
+  zfs,
 
   # Build and runtime dependencies, Darwin
   darwin,
@@ -73,16 +79,10 @@
 
   # Options
   enableCeph ? false,
-  ceph,
   enableGlusterfs ? false,
-  glusterfs,
   enableIscsi ? false,
-  openiscsi,
-  libiscsi,
   enableXen ? stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64,
-  xen,
   enableZfs ? stdenv.hostPlatform.isLinux,
-  zfs,
 }:
 
 let
