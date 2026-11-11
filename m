From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/sysfs: check that changed attributes are applied on switch
Date: Wed, 11 Nov 2026 16:18:59 +0000
Message-ID: <586792.patch.82f4f0fcfbde@nixpkgs.nixlore.dev>
In-Reply-To: <586792@nixpkgs.nixlore.dev>
References: <586792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586792/commits/82f4f0fcfbdebff8af2e1845a51eea06e92141d5
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode coding agent (ZhipuAI GLM-5.3)
---
 nixos/tests/sysfs.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/tests/sysfs.nix b/nixos/tests/sysfs.nix
index 98ea3d5c05eb..6c02fc64eec8 100644
--- a/nixos/tests/sysfs.nix
+++ b/nixos/tests/sysfs.nix
@@ -14,6 +14,12 @@
 
       block."*".queue.scheduler = "none";
     };
+
+    # Second generation with a changed value, to check that sysfs attribute
+    # changes are also applied on configuration switches, not only at boot.
+    specialisation.changed-sysfs.configuration = {
+      boot.kernel.sysfs.kernel.mm.transparent_hugepage.enabled = lib.mkForce "madvise";
+    };
   };
 
   testScript =
@@ -33,5 +39,10 @@
         '[${sysfs.kernel.mm.transparent_hugepage.defrag}]')
       check('/sys/kernel/mm/transparent_hugepage/shmem_enabled',
         '[${sysfs.kernel.mm.transparent_hugepage.shmem_enabled}]')
+
+      with subtest("apply changed sysfs attributes on switch"):
+        machine.succeed('/run/current-system/specialisation/changed-sysfs/bin/switch-to-configuration switch')
+        check('/sys/kernel/mm/transparent_hugepage/enabled',
+          '[madvise]')
     '';
 }
