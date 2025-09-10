From: "Rane" <rane+git@junkyard.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: fix install script when using Xen with EFI (#441473)
Date: Wed, 10 Sep 2025 02:21:01 +0000
Message-ID: <441644.patch.77448445c181@nixpkgs.nixlore.dev>
In-Reply-To: <441644@nixpkgs.nixlore.dev>
References: <441644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441644/commits/77448445c1813a21144dd38c4a3a53c2a1611987
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/limine/limine-install.py       | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 0e212df1047e..8cbb55c6a762 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -97,13 +97,23 @@ def is_encrypted(device: str) -> bool:
 def is_fs_type_supported(fs_type: str) -> bool:
     return fs_type.startswith('vfat')
 
-def get_copied_path_uri(path: str, target: str) -> str:
-    result = ''
 
+def get_dest_file(path: str) -> str:
     package_id = os.path.basename(os.path.dirname(path))
     suffix = os.path.basename(path)
-    dest_file = f'{package_id}-{suffix}'
-    dest_path = os.path.join(str(limine_install_dir), target, dest_file)
+    return f'{package_id}-{suffix}'
+
+
+def get_dest_path(path: str, target: str) -> str:
+    dest_file = get_dest_file(path)
+    return os.path.join(str(limine_install_dir), target, dest_file)
+
+
+def get_copied_path_uri(path: str, target: str) -> str:
+    result = ''
+
+    dest_file = get_dest_file(path)
+    dest_path = get_dest_path(path, target)
 
     if not os.path.exists(dest_path):
         copy_file(path, dest_path)
