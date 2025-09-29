From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] nixos/systemd-boot-builder: fall back to pristine initrd when secrets fail
Date: Mon, 29 Sep 2025 13:15:27 +0000
Message-ID: <447173.patch.76673e273639@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173/commits/76673e2736395156676302ae3d2293f679ae9bb8
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the .conf for that generation references a missing initrd and
the boot entry fails to load.
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py   | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 8194f771c5bb..35799e1c458d 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -622,6 +622,10 @@ def write_boot_files(boot_files: BootFileList) -> None:
             if boot_file.current:
                 print("failed to create initrd secrets!", file=sys.stderr)
                 sys.exit(1)
+            # Keep the entry bootable by leaving at least a pristine initrd
+            # in place. CopyWriter is a no-op if one already exists.
+            assert isinstance(boot_file.writer, InitrdWithSecretsWriter)
+            CopyWriter(source=boot_file.writer.source).write_boot_file(boot_path)
             print(
                 "warning: failed to create initrd secrets for generation "
                 f"{boot_file.system_identifier.generation}, an older generation",
