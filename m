From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/refind-install: clear limine script remmants
Date: Mon, 20 Oct 2025 14:00:53 +0000
Message-ID: <453874.patch.a662a6c5a5f0@nixpkgs.nixlore.dev>
In-Reply-To: <453874@nixpkgs.nixlore.dev>
References: <453874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453874/commits/a662a6c5a5f08bbc2c828007548600573bc16153
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/refind/refind-install.py | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/refind/refind-install.py b/nixos/modules/system/boot/loader/refind/refind-install.py
index f546d3d7b568..8fcc290016d7 100644
--- a/nixos/modules/system/boot/loader/refind/refind-install.py
+++ b/nixos/modules/system/boot/loader/refind/refind-install.py
@@ -275,11 +275,11 @@ def install_bootloader() -> None:
     copy_file(efi_path, dest_path)
 
     if not config('efiRemovable') and not config('canTouchEfiVariables'):
-        print('warning: boot.loader.efi.canTouchEfiVariables is set to false while boot.loader.limine.efiInstallAsRemovable.\n  This may render the system unbootable.')
+        print('warning: boot.loader.efi.canTouchEfiVariables is set to false while boot.loader.refind.efiInstallAsRemovable.\n  This may render the system unbootable.')
 
     if config('canTouchEfiVariables'):
         if config('efiRemovable'):
-            print('note: boot.loader.limine.efiInstallAsRemovable is true, no need to add EFI entry.')
+            print('note: boot.loader.refind.efiInstallAsRemovable is true, no need to add EFI entry.')
         else:
             efibootmgr = os.path.join(str(config('efiBootMgrPath')), 'bin', 'efibootmgr')
             efi_partition = find_mounted_device(str(config('efiMountPoint')))
@@ -292,7 +292,7 @@ def install_bootloader() -> None:
             if matches := re.findall(r'Boot([0-9a-fA-F]{4})\*? rEFInd', efibootmgr_output):
                 refind_boot_entry = matches[0]
 
-            # If there's already a Limine entry, replace it
+            # If there's already a rEFInd entry, replace it
             if refind_boot_entry:
                 boot_order = re.findall(r'BootOrder: ((?:[0-9a-fA-F]{4},?)*)', efibootmgr_output)[0]
 
