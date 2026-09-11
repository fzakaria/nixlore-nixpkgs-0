From: "Hao Ren Zhou" <104418647+haoren-zhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: avoid rewriting boot order on update
Date: Fri, 11 Sep 2026 15:19:59 +0000
Message-ID: <562323.patch.d9324653dcfd@nixpkgs.nixlore.dev>
In-Reply-To: <562323@nixpkgs.nixlore.dev>
References: <562323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562323/commits/d9324653dcfde99a73e9ab06cf78123cb1cb4a97
X-GitHub-Login: haoren-zhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

efibootmgr rejects -o when BootOrder contains IDs without corresponding BootXXXX variables (which can come from certain BIOS implementations).

Fix by recreating Limine entry at previous position using -c --index, or use -C if Limine was not in BootOrder.

(cherry picked from commit 4dd37d80c3de1be68418ac940ffe2774dd517081)
---
 .../system/boot/loader/limine/limine-install.py       | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 4c9db91ad65d..ea9d2c46d0ae 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -603,6 +603,14 @@ def install_bootloader() -> None:
                 # If there's already a Limine entry, replace it
                 if limine_boot_entry:
                     boot_order = re.findall(r'BootOrder: ((?:[0-9a-fA-F]{4},?)*)', efibootmgr_output)[0]
+                    normalized_boot_order = boot_order.upper().split(',')
+                    create_options = ['-C']
+                    if limine_boot_entry.upper() in normalized_boot_order:
+                        create_options = [
+                            '-c',
+                            '--index',
+                            str(normalized_boot_order.index(limine_boot_entry.upper())),
+                        ]
 
                     efibootmgr_output = subprocess.check_output([
                         efibootmgr,
@@ -612,13 +620,12 @@ def install_bootloader() -> None:
 
                     efibootmgr_output = subprocess.check_output([
                         efibootmgr,
-                        '-c',
+                        *create_options,
                         '-b', limine_boot_entry,
                         '-d', efi_disk,
                         '-p', efi_partition.removeprefix(efi_disk).removeprefix('p'),
                         '-l', f'\\efi\\limine\\{boot_file}',
                         '-L', 'Limine',
-                        '-o', boot_order,
                     ], stderr=subprocess.STDOUT, universal_newlines=True)
                 else:
                     efibootmgr_output = subprocess.check_output([
