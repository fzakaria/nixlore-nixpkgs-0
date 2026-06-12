From: "Federico" <raofederico3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: defer boot file garbage collection
Date: Fri, 12 Jun 2026 10:43:02 +0000
Message-ID: <531008.patch.56e96781b634@nixpkgs.nixlore.dev>
In-Reply-To: <531008@nixpkgs.nixlore.dev>
References: <531008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531008/commits/56e96781b634574fd0c1fb899544255abcb98075
X-GitHub-Login: Federicorao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/systemd-boot/systemd-boot-builder.py | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 06c15ee6674b..da92045f8499 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -567,15 +567,17 @@ def install_bootloader(args: argparse.Namespace) -> None:
                 default_entry_id = new_bootctl_id
                 critical_paths.update(bf.path for bf in new_boot_files)
 
-    # Garbage-collect stale kernels/initrds/entries before re-populating extra
-    # files, so that user-supplied extraEntries (which may also live under
-    # loader/entries and start with `nixos-`) are not removed again.
-    garbage_collect(boot_files)
-
     write_boot_files(boot_files, critical_paths)
 
     write_loader_conf(default_entry_id)
 
+    # Garbage-collect stale kernels/initrds/entries only after the new boot
+    # files and loader configuration are in place. Keep this before
+    # re-populating extra files so that user-supplied extraEntries (which may
+    # also live under loader/entries and start with `nixos-`) are not removed
+    # again.
+    garbage_collect(boot_files)
+
     remove_extra_files()
     run([COPY_EXTRA_FILES])
 
