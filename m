From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: use consistent IEC binary units
Date: Mon, 04 Aug 2025 01:46:29 +0000
Message-ID: <430806.patch.147866d00f04@nixpkgs.nixlore.dev>
In-Reply-To: <430806@nixpkgs.nixlore.dev>
References: <430806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430806/commits/147866d00f04cc7c5e8360f30882a29cb8e293a0
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installing manual uses inconsistent units, descriptions use base-2
IEC units, but the associated parted commands use base-10 units, which
will not result in a partition size matching the description.

As of parted 2.4 (2011) IEC binary units can be used.
---
 .../manual/installation/installing.chapter.md | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 4ae8bf494848..3e7f7f6a0aed 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -207,14 +207,14 @@ update /etc/fstab.
     which will be used by the boot partition.
 
     ```ShellSession
-    # parted /dev/sda -- mkpart root ext4 512MB -8GB
+    # parted /dev/sda -- mkpart root ext4 512MiB -8GiB
     ```
 
 3.  Next, add a *swap* partition. The size required will vary according
-    to needs, here a 8GB one is created.
+    to needs, here a 8GiB one is created.
 
     ```ShellSession
-    # parted /dev/sda -- mkpart swap linux-swap -8GB 100%
+    # parted /dev/sda -- mkpart swap linux-swap -8GiB 100%
     ```
 
     ::: {.note}
@@ -227,7 +227,7 @@ update /etc/fstab.
     reserved 512MiB at the start of the disk.
 
     ```ShellSession
-    # parted /dev/sda -- mkpart ESP fat32 1MB 512MB
+    # parted /dev/sda -- mkpart ESP fat32 1MiB 512MiB
     # parted /dev/sda -- set 3 esp on
     ```
     ::: {.note}
@@ -258,7 +258,7 @@ update /etc/fstab.
     end part, where the swap will live.
 
     ```ShellSession
-    # parted /dev/sda -- mkpart primary 1MB -8GB
+    # parted /dev/sda -- mkpart primary 1MiB -8GiB
     ```
 
 3.  Set the root partition's boot flag to on. This allows the disk to be booted from.
@@ -268,10 +268,10 @@ update /etc/fstab.
     ```
 
 4.  Finally, add a *swap* partition. The size required will vary
-    according to needs, here a 8GB one is created.
+    according to needs, here a 8GiB one is created.
 
     ```ShellSession
-    # parted /dev/sda -- mkpart primary linux-swap -8GB 100%
+    # parted /dev/sda -- mkpart primary linux-swap -8GiB 100%
     ```
 
     ::: {.note}
@@ -517,8 +517,8 @@ corresponding configuration Nix expression.
 ### Example partition schemes for NixOS on `/dev/sda` (MBR)
 ```ShellSession
 # parted /dev/sda -- mklabel msdos
-# parted /dev/sda -- mkpart primary 1MB -8GB
-# parted /dev/sda -- mkpart primary linux-swap -8GB 100%
+# parted /dev/sda -- mkpart primary 1MiB -8GiB
+# parted /dev/sda -- mkpart primary linux-swap -8GiB 100%
 ```
 :::
 
@@ -526,9 +526,9 @@ corresponding configuration Nix expression.
 ### Example partition schemes for NixOS on `/dev/sda` (UEFI)
 ```ShellSession
 # parted /dev/sda -- mklabel gpt
-# parted /dev/sda -- mkpart root ext4 512MB -8GB
-# parted /dev/sda -- mkpart swap linux-swap -8GB 100%
-# parted /dev/sda -- mkpart ESP fat32 1MB 512MB
+# parted /dev/sda -- mkpart root ext4 512MiB -8GiB
+# parted /dev/sda -- mkpart swap linux-swap -8GiB 100%
+# parted /dev/sda -- mkpart ESP fat32 1MiB 512MiB
 # parted /dev/sda -- set 3 esp on
 ```
 :::
