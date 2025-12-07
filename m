From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/44] linux/common-config: enable KEXEC_HANDOVER
Date: Sun, 07 Dec 2025 02:39:49 +0000
Message-ID: <468593.patch.fb1490368bac@nixpkgs.nixlore.dev>
In-Reply-To: <468593@nixpkgs.nixlore.dev>
References: <468593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468593/commits/fb1490368bac9296fe9122d98b6b848187523827
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KEXEC_HANDOVER is a cool new Linux kernel feature that allows for state
to be preserved across kexec'ed kernels.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 82432a9773df..5ea3e16a8c55 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1224,6 +1224,7 @@ let
 
         KEXEC_FILE = option yes;
         KEXEC_JUMP = option yes;
+        KEXEC_HANDOVER = whenAtLeast "6.16" (option yes);
 
         PARTITION_ADVANCED = yes; # Needed for LDM_PARTITION
         # Windows Logical Disk Manager (Dynamic Disk) support
