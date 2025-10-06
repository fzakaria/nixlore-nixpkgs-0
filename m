From: "Cees de Groot" <cg@cdegroot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Initial patch
Date: Mon, 06 Oct 2025 14:08:59 +0000
Message-ID: <449150.patch.713f4030f2be@nixpkgs.nixlore.dev>
In-Reply-To: <449150@nixpkgs.nixlore.dev>
References: <449150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449150/commits/713f4030f2bef4086541342ce28531065630550f
X-GitHub-Login: cdegroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0003-substitute-lvm2-commands.patch       | 100 ++++++++++++++++++
 pkgs/by-name/li/libvirt/package.nix           |  27 ++++-
 2 files changed, 125 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/li/libvirt/0003-substitute-lvm2-commands.patch

diff --git a/pkgs/by-name/li/libvirt/0003-substitute-lvm2-commands.patch b/pkgs/by-name/li/libvirt/0003-substitute-lvm2-commands.patch
new file mode 100644
index 000000000000..f7526723ce2e
--- /dev/null
+++ b/pkgs/by-name/li/libvirt/0003-substitute-lvm2-commands.patch
@@ -0,0 +1,100 @@
+diff --git a/src/storage/storage_backend_logical.c b/src/storage/storage_backend_logical.c
+index 51e9337820..dea1e9f166 100644
+--- a/src/storage/storage_backend_logical.c
++++ b/src/storage/storage_backend_logical.c
+@@ -49,7 +49,7 @@ virStorageBackendLogicalSetActive(virStoragePoolObj *pool,
+     g_autoptr(virCommand) cmd = NULL;
+     int ret;
+ 
+-    cmd = virStorageBackendLogicalChangeCmd("vgchange", def, on);
++    cmd = virStorageBackendLogicalChangeCmd("@vgchange@", def, on);
+ 
+     virObjectUnlock(pool);
+     ret = virCommandRun(cmd, NULL);
+@@ -70,7 +70,7 @@ virStorageBackendLogicalRemoveDevice(const char *path)
+ {
+     g_autoptr(virCommand) cmd = NULL;
+ 
+-    cmd = virCommandNewArgList("pvremove", path, NULL);
++    cmd = virCommandNewArgList("@pvremove@", path, NULL);
+     if (virCommandRun(cmd, NULL) < 0)
+         VIR_INFO("Failed to pvremove logical device '%s'", path);
+ }
+@@ -100,7 +100,7 @@ virStorageBackendLogicalInitializeDevice(const char *path)
+      * Initialize the physical volume because vgcreate is not
+      * clever enough todo this for us :-(
+      */
+-    pvcmd = virCommandNewArgList("pvcreate", path, NULL);
++    pvcmd = virCommandNewArgList("@pvcreate@", path, NULL);
+     return virCommandRun(pvcmd, NULL);
+ }
+ 
+@@ -380,7 +380,7 @@ virStorageBackendLogicalFindLVs(virStoragePoolObj *pool,
+     };
+     g_autoptr(virCommand) cmd = NULL;
+ 
+-    cmd = virCommandNewArgList("lvs",
++    cmd = virCommandNewArgList("@lvs@",
+                                "--separator", "#",
+                                "--noheadings",
+                                "--units", "b",
+@@ -487,7 +487,7 @@ virStorageBackendLogicalGetPoolSources(virStoragePoolSourceList *sourceList)
+     if (virCommandRun(vgcmd, NULL) < 0)
+         VIR_WARN("Failure when running vgscan to refresh physical volumes");
+ 
+-    pvcmd = virCommandNewArgList("pvs",
++    pvcmd = virCommandNewArgList("@pvs@",
+                                  "--noheadings",
+                                  "-o", "pv_name,vg_name",
+                                  NULL, NULL);
+@@ -658,7 +658,7 @@ virStorageBackendLogicalBuildPool(virStoragePoolObj *pool,
+                              VIR_STORAGE_POOL_BUILD_NO_OVERWRITE,
+                              cleanup);
+ 
+-    vgcmd = virCommandNewArgList("vgcreate", def->source.name, NULL);
++    vgcmd = virCommandNewArgList("@vgcreate@", def->source.name, NULL);
+ 
+     for (i = 0; i < def->source.ndevice; i++) {
+         const char *path = def->source.devices[i].path;
+@@ -720,7 +720,7 @@ virStorageBackendLogicalRefreshPool(virStoragePoolObj *pool)
+     if (virStorageBackendLogicalFindLVs(pool, NULL) < 0)
+         return -1;
+ 
+-    cmd = virCommandNewArgList("vgs",
++    cmd = virCommandNewArgList("@vgs@",
+                                "--separator", ":",
+                                "--noheadings",
+                                "--units", "b",
+@@ -769,7 +769,7 @@ virStorageBackendLogicalDeletePool(virStoragePoolObj *pool,
+     virCheckFlags(0, -1);
+ 
+     /* first remove the volume group */
+-    cmd = virCommandNewArgList("vgremove",
++    cmd = virCommandNewArgList("@vgremove@",
+                                "-f", def->source.name,
+                                NULL);
+     if (virCommandRun(cmd, NULL) < 0)
+@@ -795,8 +795,8 @@ virStorageBackendLogicalDeleteVol(virStoragePoolObj *pool G_GNUC_UNUSED,
+ 
+     virWaitForDevices();
+ 
+-    lvchange_cmd = virCommandNewArgList("lvchange", "-aln", vol->target.path, NULL);
+-    lvremove_cmd = virCommandNewArgList("lvremove", "-f", vol->target.path, NULL);
++    lvchange_cmd = virCommandNewArgList("@lvchange@", "-aln", vol->target.path, NULL);
++    lvremove_cmd = virCommandNewArgList("@lvremove@", "-f", vol->target.path, NULL);
+ 
+     if (virCommandRun(lvremove_cmd, NULL) < 0) {
+         if (virCommandRun(lvchange_cmd, NULL) < 0) {
+diff --git a/tests/storagepoolxml2argvtest.c b/tests/storagepoolxml2argvtest.c
+index d5c2531ab8..f24427666f 100644
+--- a/tests/storagepoolxml2argvtest.c
++++ b/tests/storagepoolxml2argvtest.c
+@@ -43,7 +43,7 @@ testCompareXMLToArgvFiles(bool shouldFail,
+         break;
+ 
+     case VIR_STORAGE_POOL_LOGICAL:
+-        cmd = virStorageBackendLogicalChangeCmd("vgchange", def, true);
++        cmd = virStorageBackendLogicalChangeCmd("@vgchange@", def, true);
+         break;
+ 
+     case VIR_STORAGE_POOL_DIR:
diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 5b19ab79011e..e8d496951415 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -52,7 +52,6 @@
   libnl ? null,
   libpciaccess ? null,
   libtirpc ? null,
-  lvm2 ? null,
   numactl ? null,
   numad ? null,
   parted ? null,
@@ -76,6 +75,8 @@
   xen,
   enableZfs ? stdenv.hostPlatform.isLinux,
   zfs,
+  enableLvm2 ? stdenv.hostPlatform.isLinux,
+  lvm2
 }:
 
 let
@@ -106,6 +107,9 @@ let
     ++ lib.optionals enableZfs [
       zfs
     ]
+    ++ lib.optionals enableLvm2 [
+      zfs
+    ]
   );
 in
 
@@ -113,6 +117,7 @@ assert enableXen -> isLinux && isx86_64;
 assert enableCeph -> isLinux;
 assert enableGlusterfs -> isLinux;
 assert enableZfs -> isLinux;
+assert enableLvm2 -> isLinux;
 
 stdenv.mkDerivation rec {
   pname = "libvirt";
@@ -135,6 +140,22 @@ stdenv.mkDerivation rec {
       zfs = "${zfs}/bin/zfs";
       zpool = "${zfs}/bin/zpool";
     })
+  ]
+  ++ lib.optionals enableLvm2 [
+    (replaceVars ./0003-substitute-lvm2-commands.patch {
+      vgchange = "${lvm2}/bin/vgchange";
+      pvremove = "${lvm2}/bin/pvremove";
+      pvcreate = "${lvm2}/bin/pvcreate";
+      lvs = "${lvm2}/bin/lvs";
+      vgscan = "${lvm2}/bin/vgscan";
+      pvs = "${lvm2}/bin/pvs";
+      vgcreate = "${lvm2}/bin/vgcreate";
+      vgs = "${lvm2}/bin/vgs";
+      vgremove = "${lvm2}/bin/vgremove";
+      lvchange = "${lvm2}/bin/lvchange";
+      lvremove = "${lvm2}/bin/lvremove";
+      lvcreate = "${lvm2}/bin/lvcreate";
+    })
   ];
 
   # remove some broken tests
@@ -243,7 +264,8 @@ stdenv.mkDerivation rec {
     openiscsi
   ]
   ++ lib.optionals enableXen [ xen ]
-  ++ lib.optionals enableZfs [ zfs ];
+  ++ lib.optionals enableZfs [ zfs ]
+  ++ lib.optionals enableLvm2 [ lvm2 ];
 
   preConfigure =
     let
@@ -357,6 +379,7 @@ stdenv.mkDerivation rec {
       (storage "scsi" true)
       (storage "vstorage" isLinux)
       (storage "zfs" enableZfs)
+      (storage "lvm" enableLvm2)
     ];
 
   doCheck = true;
