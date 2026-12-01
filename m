From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/87] libvirt: put util-linux on the runtime path
Date: Tue, 01 Dec 2026 15:28:18 +0000
Message-ID: <596149.patch.b53f5315b82a@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/b53f5315b82a3fba4032933a7be678568063a3bf
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fs and netfs storage pool backends call mount, umount and mkfs.
Since [0] (v11.4.0) libvirt no longer accepts a build-time path for
them but looks them up in PATH at runtime, which made our substitution
a silent no-op.

[0]: https://gitlab.com/libvirt/libvirt/-/commit/69eff8ed22086e07735bc1b30d8fe990b8defdc2

On-behalf-of: SAP philipp.schuster@sap.com
Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 pkgs/by-name/li/libvirt/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 49d961067e82..6d4103f1388c 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -95,6 +95,7 @@ let
       passt
       pmutils
       systemd
+      util-linux
     ]
     ++ lib.optionals enableIscsi [
       libiscsi
@@ -141,13 +142,6 @@ stdenv.mkDerivation rec {
     # delete only the first occurrence of this
     sed -i '0,/qemuxmlconftest/{/qemuxmlconftest/d;}' tests/meson.build
 
-  ''
-  + lib.optionalString isLinux ''
-    for binary in mount umount mkfs; do
-      substituteInPlace meson.build \
-        --replace "find_program('$binary'" "find_program('${lib.getBin util-linux}/bin/$binary'"
-    done
-
   ''
   + lib.optionalString isLinux ''
     sed -i 's,define PARTED "parted",define PARTED "${parted}/bin/parted",' \
