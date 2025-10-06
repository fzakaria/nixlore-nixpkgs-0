From: "Cees de Groot" <cg@cdegroot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add some missed commands
Date: Mon, 06 Oct 2025 14:09:00 +0000
Message-ID: <449150.patch.c99989daba1e@nixpkgs.nixlore.dev>
In-Reply-To: <449150@nixpkgs.nixlore.dev>
References: <449150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449150/commits/c99989daba1e5b0104ab091ad1b0b972ba3da6db
X-GitHub-Login: cdegroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0003-substitute-lvm2-commands.patch        | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/0003-substitute-lvm2-commands.patch b/pkgs/by-name/li/libvirt/0003-substitute-lvm2-commands.patch
index f7526723ce2e..bec24157159e 100644
--- a/pkgs/by-name/li/libvirt/0003-substitute-lvm2-commands.patch
+++ b/pkgs/by-name/li/libvirt/0003-substitute-lvm2-commands.patch
@@ -1,5 +1,5 @@
 diff --git a/src/storage/storage_backend_logical.c b/src/storage/storage_backend_logical.c
-index 51e9337820..dea1e9f166 100644
+index 51e9337820..cff78a6e81 100644
 --- a/src/storage/storage_backend_logical.c
 +++ b/src/storage/storage_backend_logical.c
 @@ -49,7 +49,7 @@ virStorageBackendLogicalSetActive(virStoragePoolObj *pool,
@@ -38,7 +38,12 @@ index 51e9337820..dea1e9f166 100644
                                 "--separator", "#",
                                 "--noheadings",
                                 "--units", "b",
-@@ -487,7 +487,7 @@ virStorageBackendLogicalGetPoolSources(virStoragePoolSourceList *sourceList)
+@@ -483,11 +483,11 @@ virStorageBackendLogicalGetPoolSources(virStoragePoolSourceList *sourceList)
+      * that might be hanging around, so if this fails for some reason, the
+      * worst that happens is that scanning doesn't pick everything up
+      */
+-    vgcmd = virCommandNew("vgscan");
++    vgcmd = virCommandNew("@vgscan@");
      if (virCommandRun(vgcmd, NULL) < 0)
          VIR_WARN("Failure when running vgscan to refresh physical volumes");
  
@@ -85,6 +90,15 @@ index 51e9337820..dea1e9f166 100644
  
      if (virCommandRun(lvremove_cmd, NULL) < 0) {
          if (virCommandRun(lvchange_cmd, NULL) < 0) {
+@@ -825,7 +825,7 @@ virStorageBackendLogicalLVCreate(virStorageVolDef *vol,
+         return -1;
+     }
+ 
+-    cmd = virCommandNewArgList("lvcreate",
++    cmd = virCommandNewArgList("@lvcreate@",
+                                "--name", vol->name,
+                                NULL);
+     virCommandAddArg(cmd, "-L");
 diff --git a/tests/storagepoolxml2argvtest.c b/tests/storagepoolxml2argvtest.c
 index d5c2531ab8..f24427666f 100644
 --- a/tests/storagepoolxml2argvtest.c
