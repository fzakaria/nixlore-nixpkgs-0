From: "Hao Ren Zhou" <104418647+haoren-zhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: avoid rewriting boot order on update
Date: Fri, 24 Jul 2026 09:17:29 +0000
Message-ID: <545167.patch.4dd37d80c3de@nixpkgs.nixlore.dev>
In-Reply-To: <545167@nixpkgs.nixlore.dev>
References: <545167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545167/commits/4dd37d80c3de1be68418ac940ffe2774dd517081
X-GitHub-Login: haoren-zhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

efibootmgr rejects -o when BootOrder contains IDs without corresponding BootXXXX variables (which can come from certain BIOS implementations).

Fix by recreating Limine entry at previous position using -c --index, or use -C if Limine was not in BootOrder.
---
 .../system/boot/loader/limine/limine-install.py      | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index dacf4a339d0e..d6858331819d 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -730,6 +730,14 @@ def install_bootloader() -> None:
                     boot_order = re.findall(
                         r"BootOrder: ((?:[0-9a-fA-F]{4},?)*)", efibootmgr_output
                     )[0]
+                    normalized_boot_order = boot_order.upper().split(",")
+                    create_options = ["-C"]
+                    if limine_boot_entry.upper() in normalized_boot_order:
+                        create_options = [
+                            "-c",
+                            "--index",
+                            str(normalized_boot_order.index(limine_boot_entry.upper())),
+                        ]
 
                     efibootmgr_output = subprocess.check_output(
                         [
@@ -745,7 +753,7 @@ def install_bootloader() -> None:
                     efibootmgr_output = subprocess.check_output(
                         [
                             efibootmgr,
-                            "-c",
+                            *create_options,
                             "-b",
                             limine_boot_entry,
                             "-d",
@@ -756,8 +764,6 @@ def install_bootloader() -> None:
                             f"\\efi\\limine\\{boot_file}",
                             "-L",
                             "Limine",
-                            "-o",
-                            boot_order,
                         ],
                         stderr=subprocess.STDOUT,
                         universal_newlines=True,
