From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] samba: 4.23.10 -> 4.25.1
Date: Thu, 05 Nov 2026 01:39:00 +0000
Message-ID: <583420.patch.33a7d9ade746@nixpkgs.nixlore.dev>
In-Reply-To: <583420@nixpkgs.nixlore.dev>
References: <583420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583420/commits/33a7d9ade746f3635d31257d67a6436d814c2d92
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.samba.org/samba/history/samba-4.25.1.html
(cherry picked from commit 3ee24e707f1133d46752491fd361f2b09eacde4e)
---
 pkgs/servers/samba/4.x-no-persistent-install.patch | 6 ++++--
 pkgs/servers/samba/4.x.nix                         | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/samba/4.x-no-persistent-install.patch b/pkgs/servers/samba/4.x-no-persistent-install.patch
index abd13c3a2f9b..f9f8f32075f3 100644
--- a/pkgs/servers/samba/4.x-no-persistent-install.patch
+++ b/pkgs/servers/samba/4.x-no-persistent-install.patch
@@ -11,7 +11,7 @@ index e9cd89436a3..893b9a4c59e 100644
                                destname=fmode[0], chmod=fmode[1])
  
      # If this is a direct install and there are no event scripts
-@@ -901,17 +901,13 @@ def build(bld):
+@@ -901,19 +901,13 @@ def build(bld):
      ]
  
      for t in etc_scripts:
@@ -24,8 +24,10 @@ index e9cd89436a3..893b9a4c59e 100644
                        'config/notification.README',
                        destname='README')
  
+-    bld.INSTALL_DIR(bld.env.CTDB_LOCKDIR)
 -    bld.INSTALL_DIR(bld.env.CTDB_LOGDIR)
--    bld.INSTALL_DIR(bld.env.CTDB_RUNDIR)
+-    bld.INSTALL_DIR(bld.env.CTDB_PIDDIR)
+-    bld.INSTALL_DIR(bld.env.CTDB_SOCKETDIR)
 -    bld.INSTALL_DIR(bld.env.CTDB_VARDIR)
 -
      for d in ['volatile', 'persistent', 'state']:
diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 0501e150e708..1ca007c9b90b 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -81,11 +81,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "samba";
-  version = "4.23.10";
+  version = "4.25.1";
 
   src = fetchurl {
     url = "https://download.samba.org/pub/samba/stable/samba-${finalAttrs.version}.tar.gz";
-    hash = "sha256-50s/SV1+SOZxC1Aas4HIDd88uZxmBHMtNgQCZdnK9FI=";
+    hash = "sha256-fzZ1Rbymmqlol2KPgvDwTUtms7yzbLl4ubuVLEtMQo0=";
   };
 
   outputs = [
