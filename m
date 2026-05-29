From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: fix ZFS tests
Date: Fri, 29 May 2026 15:08:13 +0000
Message-ID: <525613.patch.c5feb3c42401@nixpkgs.nixlore.dev>
In-Reply-To: <525613@nixpkgs.nixlore.dev>
References: <525613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525613/commits/c5feb3c42401a55ccdae55d1aad7c2a5a35a9612
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after a2e55e31d6b, `boot.zfs.forceImportRoot` defaults to false.
This leads to the ZFS installer tests failing as they have differnt
hostids in install and boot and the filesystem doesn't get exported
properly.
This change sets the hostid, so that an import without --force works.
---
 nixos/tests/installer.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index f1e1788127cb..531d075d75cf 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1276,6 +1276,7 @@ in
   separateBootZfs = makeInstallerTest "separateBootZfs" {
     extraInstallerConfig = {
       boot.supportedFilesystems = [ "zfs" ];
+      networking.hostId = "00000000";
     };
 
     extraConfig = ''
@@ -1348,6 +1349,7 @@ in
   zfsroot = makeInstallerTest "zfs-root" {
     extraInstallerConfig = {
       boot.supportedFilesystems = [ "zfs" ];
+      networking.hostId = "00000000";
     };
 
     extraConfig = ''
