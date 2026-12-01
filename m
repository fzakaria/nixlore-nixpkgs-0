From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/87] libvirt: group and sort the input arguments
Date: Tue, 01 Dec 2026 15:28:20 +0000
Message-ID: <596149.patch.cf291bbbb347@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/cf291bbbb3473fd7890a4a732b51347003fa8ff5
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the list more maintainable.

On-behalf-of: SAP philipp.schuster@sap.com
Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 pkgs/by-name/li/libvirt/package.nix | 55 +++++++++++++++++------------
 1 file changed, 32 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 653a7d910b16..4cf168587c92 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -1,18 +1,23 @@
 {
+  # Nix helpers
+  fetchFromGitLab,
   lib,
+  nixosTests,
+  replaceVars,
+  runtimeShell,
+  stdenv,
+  writeScript,
+  writeShellApplication,
+
+  # Build and runtime dependencies
   bash,
   bash-completion,
-  coreutils,
   curl,
-  darwin,
-  dnsmasq,
   docutils,
-  fetchFromGitLab,
   gettext,
   glib,
   gnutls,
-  iproute2,
-  iptables,
+  json_c,
   libpcap,
   libssh2,
   libtasn1,
@@ -20,32 +25,18 @@
   libxslt,
   makeWrapper,
   meson,
-  nftables,
   ninja,
-  openssh,
-  passt,
   perl,
-  polkit,
   pkg-config,
-  pmutils,
   python3,
   readline,
   rpcsvc-proto,
-  runtimeShell,
-  stdenv,
-  replaceVars,
-  json_c,
-  writeScript,
-  writeShellApplication,
-  nixosTests,
 
-  # Linux
+  # Build and runtime dependencies, Linux
   acl ? null,
   attr ? null,
   audit ? null,
-  dmidecode ? null,
   fuse3 ? null,
-  kmod ? null,
   libapparmor ? null,
   libcap_ng ? null,
   libnl ? null,
@@ -53,13 +44,31 @@
   libtirpc ? null,
   lvm2 ? null,
   numactl ? null,
-  numad ? null,
   parted ? null,
   systemd ? null,
   util-linux ? null,
 
-  # Darwin
+  # Build and runtime dependencies, Darwin
+  darwin,
   libiconv,
+
+  # Runtime dependencies
+  dnsmasq,
+
+  # Runtime dependencies, Linux
+  coreutils,
+  dmidecode ? null,
+  iproute2,
+  iptables,
+  kmod ? null,
+  nftables,
+  numad ? null,
+  openssh,
+  passt,
+  pmutils,
+  polkit,
+
+  # Runtime dependencies, Darwin
   qemu,
 
   # Options
