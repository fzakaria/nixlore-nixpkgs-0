From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Thu, 30 Jul 2026 22:40:11 +0000
Message-ID: <547573.patch.8d721cd4327e@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/8d721cd4327e1835f42d35b0a4f0cb97a296b924
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling `CONFIG_MODULE_DECOMPRESS` allows for the kernel to natively
support module decompression via the `MODULE_INIT_COMPRESSED_FILE` flag
to `finit_module()`. This makes it easier for kernel module loading
utilities such as kmod since they don't need to be shipped with the
userspace decompression libraries.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index b30adcd27ea4..805ad48e033b 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1181,6 +1181,7 @@ let
         ];
         MODULE_COMPRESS_ALL = whenAtLeast "6.12" yes;
         MODULE_COMPRESS_XZ = yes;
+        MODULE_DECOMPRESS = whenAtLeast "6.0" yes;
 
         SYSVIPC = yes; # System-V IPC
 
