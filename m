From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] nixos/systemd-boot-builder: clarify stale initrd secrets warning
Date: Mon, 29 Sep 2025 13:15:29 +0000
Message-ID: <447173.patch.30552ab00b03@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173/commits/30552ab00b033225943fe34ff8b22050b9110a41
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tell the user what actually happens (the old secrets stay in place) and
how to get rid of the warning, instead of just saying it is "normal".

Suggested-by: Will Fancher <elvishjerricco@gmail.com>
---
 .../boot/loader/systemd-boot/systemd-boot-builder.py | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 3ca697bfe2ea..1f2210133532 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -634,13 +634,11 @@ def write_boot_files(boot_files: BootFileList) -> None:
             assert isinstance(boot_file.writer, InitrdWithSecretsWriter)
             CopyWriter(source=boot_file.writer.source).write_boot_file(boot_path)
             print(
-                "warning: failed to create initrd secrets for generation "
-                f"{boot_file.system_identifier.generation}, an older generation",
-                file=sys.stderr,
-            )
-            print(
-                "note: this is normal after having removed "
-                "or renamed a file in `boot.initrd.secrets`",
+                "warning: failed to update initrd secrets for an older "
+                f"generation ({boot_file.system_identifier.generation}). The "
+                "previous secrets in this initrd will continue to be used. "
+                "To silence this warning, restore the secret files to their "
+                "original locations or delete this generation.",
                 file=sys.stderr,
             )
 
