From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/refind-install: install config file into /boot/EFI too if efiRemovable is selected
Date: Mon, 20 Oct 2025 14:00:55 +0000
Message-ID: <453874.patch.a21f8ffb0184@nixpkgs.nixlore.dev>
In-Reply-To: <453874@nixpkgs.nixlore.dev>
References: <453874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453874/commits/a21f8ffb01849319fbacee65da9cab519a229bb9
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/refind/refind-install.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/refind/refind-install.py b/nixos/modules/system/boot/loader/refind/refind-install.py
index 8fcc290016d7..db9b849ed720 100644
--- a/nixos/modules/system/boot/loader/refind/refind-install.py
+++ b/nixos/modules/system/boot/loader/refind/refind-install.py
@@ -197,7 +197,7 @@ def copy_file(from_path: str, to_path: str):
 def install_bootloader() -> None:
     global refind_dir
 
-    refind_dir = os.path.join(str(config('efiMountPoint')), 'efi', 'refind')
+    refind_dir = os.path.join(str(config('efiMountPoint')), 'efi', 'boot' if config('efiRemovable') else 'refind')
 
     if not os.path.exists(refind_dir):
         os.makedirs(refind_dir)
@@ -270,7 +270,7 @@ def install_bootloader() -> None:
         raise Exception(f'Unsupported CPU family: {cpu_family}')
 
     efi_path = os.path.join(config('refindPath'), 'share', 'refind', efi_file)
-    dest_path = os.path.join(config('efiMountPoint'), 'efi', 'boot' if config('efiRemovable') else 'refind', boot_file)
+    dest_path = os.path.join(refind_dir, boot_file)
 
     copy_file(efi_path, dest_path)
 
