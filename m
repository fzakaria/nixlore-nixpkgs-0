From: "Demi Marie Obenour" <demiobenour@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: Add DAX support for filesystems
Date: Sun, 15 Mar 2026 09:38:14 +0000
Message-ID: <500028.patch.1337aaf441c2@nixpkgs.nixlore.dev>
In-Reply-To: <500028@nixpkgs.nixlore.dev>
References: <500028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500028/commits/1337aaf441c2e32a434307c43193b487ca192986
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows mmap of a virtio-pmem device to map host page cache directly
into userspace.  Fedora already enables FS_DAX.

Signed-off-by: Demi Marie Obenour <demiobenour@gmail.com>
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 66859facc6d9..70dfebee57b9 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -685,6 +685,8 @@ let
       FANOTIFY = yes;
       FANOTIFY_ACCESS_PERMISSIONS = yes;
 
+      FS_DAX = yes;
+
       TMPFS = yes;
       TMPFS_POSIX_ACL = yes;
       FS_ENCRYPTION = yes;
