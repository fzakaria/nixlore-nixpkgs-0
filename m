From: "Avery Terrel" <avery@averymt.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] linux: enable BSD_DISKLABEL
Date: Thu, 30 Jul 2026 22:40:19 +0000
Message-ID: <547573.patch.92453f265c50@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/92453f265c5016405b5f1775a99b0e16934bee10
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables support for reading subpartitions created on BSD systems.
UFS read-only support is already enabled (=m) by default, so no changes
are necessary.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 70b251065dc2..813406c55d3a 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1292,7 +1292,7 @@ let
         KEXEC_HANDOVER = whenAtLeast "6.16" (option yes);
         LIVEUPDATE = whenAtLeast "6.19" (option yes);
 
-        PARTITION_ADVANCED = yes; # Needed for LDM_PARTITION
+        PARTITION_ADVANCED = yes; # Needed for LDM_PARTITION and BSD_DISKLABEL
         # Windows Logical Disk Manager (Dynamic Disk) support
         LDM_PARTITION = yes;
         LOGIRUMBLEPAD2_FF = yes; # Logitech Rumblepad 2 force feedback
@@ -1300,6 +1300,8 @@ let
         MEDIA_ATTACH = yes;
         MEGARAID_NEWGEN = yes;
 
+        BSD_DISKLABEL = yes;
+
         MLX5_CORE_EN = option yes;
 
         NVME_MULTIPATH = yes;
