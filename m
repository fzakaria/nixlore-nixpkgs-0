From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/61] nixos/tzpfms: Drop systemd stage 1 conditions
Date: Mon, 12 Oct 2026 01:06:00 +0000
Message-ID: <573038.patch.e76291204613@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/e76291204613c10d26d0dbda785021d7f9dd82af
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tzpfms.nix | 52 ++++++++++++----------------
 1 file changed, 22 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/system/boot/tzpfms.nix b/nixos/modules/system/boot/tzpfms.nix
index e1ca02b3a209..bd40fb9e2cf4 100644
--- a/nixos/modules/system/boot/tzpfms.nix
+++ b/nixos/modules/system/boot/tzpfms.nix
@@ -152,10 +152,6 @@ in
           config.boot.supportedFilesystems.zfs or config.boot.initrd.supportedFilesystems.zfs or false;
         message = "ZFS filesystem support needs to be enabled for boot.tzpfms to work";
       }
-      {
-        assertion = initrdPools != { } -> config.boot.initrd.systemd.enable;
-        message = "boot.zfs.tzpfms requires boot.initrd.systemd.enable = true";
-      }
       {
         assertion =
           !(cfgZFS.requestEncryptionCredentials == true) || cfgZFS.requestEncryptionCredentials == [ ];
@@ -201,32 +197,28 @@ in
           "tpm_crb"
         ];
       })
-      (lib.mkIf needsInitrd (
-        lib.mkMerge [
-          (lib.mkIf config.boot.initrd.systemd.enable {
-            systemd.extraBin = {
-              zfs-tpm-list = "${lib.getBin cfg.package}/bin/zfs-tpm-list";
-            }
-            // lib.optionalAttrs (lib.elem "TPM2" cfg.backends) {
-              zfs-tpm2-load-key = "${lib.getBin cfg.package}/bin/zfs-tpm2-load-key";
-            }
-            // lib.optionalAttrs (lib.elem "TPM1.X" cfg.backends) {
-              zfs-tpm1x-load-key = "${lib.getBin cfg.package}/bin/zfs-tpm1x-load-key";
-            };
-            systemd.storePaths =
-              lib.optional (lib.elem "TPM2" cfg.backends) pkgs.tpm2-tss
-              ++ lib.optional (lib.elem "TPM1.X" cfg.backends) pkgs.trousers;
-            systemd.services = lib.genAttrs' initrdPools (pool: {
-              name = "tzpfms-load-${pool}";
-              value = mkTzpfmsService {
-                inherit pool;
-                mountUnits = initrdMountsByPool.${pool} or [ ];
-                script = mkTzpfmsScript (datasetsByPool.${pool} or [ ]);
-              };
-            });
-          })
-        ]
-      ))
+      (lib.mkIf needsInitrd {
+        systemd.extraBin = {
+          zfs-tpm-list = "${lib.getBin cfg.package}/bin/zfs-tpm-list";
+        }
+        // lib.optionalAttrs (lib.elem "TPM2" cfg.backends) {
+          zfs-tpm2-load-key = "${lib.getBin cfg.package}/bin/zfs-tpm2-load-key";
+        }
+        // lib.optionalAttrs (lib.elem "TPM1.X" cfg.backends) {
+          zfs-tpm1x-load-key = "${lib.getBin cfg.package}/bin/zfs-tpm1x-load-key";
+        };
+        systemd.storePaths =
+          lib.optional (lib.elem "TPM2" cfg.backends) pkgs.tpm2-tss
+          ++ lib.optional (lib.elem "TPM1.X" cfg.backends) pkgs.trousers;
+        systemd.services = lib.genAttrs' initrdPools (pool: {
+          name = "tzpfms-load-${pool}";
+          value = mkTzpfmsService {
+            inherit pool;
+            mountUnits = initrdMountsByPool.${pool} or [ ];
+            script = mkTzpfmsScript (datasetsByPool.${pool} or [ ]);
+          };
+        });
+      })
     ];
 
     systemd.services = lib.genAttrs' systemPools (
