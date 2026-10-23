From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: sign .efi files in additionalFiles too
Date: Fri, 23 Oct 2026 12:56:43 +0000
Message-ID: <577845.patch.a985c8ea0df9@nixpkgs.nixlore.dev>
In-Reply-To: <577845@nixpkgs.nixlore.dev>
References: <577845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577845/commits/a985c8ea0df90236117ad1ee02dfe999cf144e44
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we add efi files in additionalFiles to be copied, the system
may fail to boot them unless they are signed by Microsoft, so sign
them explicitly here.

Currently for all the files listed in additionalFiles, if it's a EFI
or EFI like file that can be signed, we sign it, unless it's marked to
be skipped. We can definitely invert this approach, if needed, making
this opt in.

Assisted-by: Opencode (Minimax 3.1 Flash)
---
 .../boot/loader/limine/limine-install.py      | 60 +++++++++++++++++
 .../system/boot/loader/limine/limine.nix      | 43 +++++++++++++
 nixos/tests/limine/secure-boot.nix            | 64 +++++++++++++++----
 3 files changed, 154 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 3191736b3ab0..075a53775869 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -436,6 +436,37 @@ def copy_file(from_path: str, to_path: str):
     paths[to_path] = True
 
 
+def is_pe_coff_image(path: str) -> bool:
+    """Check whether path is a PE/COFF image, which is what sbctl can sign.
+
+    sbctl parses the file as PE/COFF and ignores the filename entirely, so the
+    extension is deliberately not taken into account here. This mirrors the
+    checks done by Go's debug/pe: the DOS "MZ" magic, a "PE\\0\\0" signature
+    at the offset stored at 0x3c, and a recognised optional header magic.
+    """
+    try:
+        with open(path, "rb") as file:
+            if file.read(2) != b"MZ":
+                return False
+
+            # The PE signature offset lives in the last 4 bytes of the DOS header.
+            file.seek(0x3C)
+            offset = int.from_bytes(file.read(4), "little")
+            file.seek(offset)
+
+            if file.read(4) != b"PE\0\0":
+                return False
+
+            # The optional header follows the signature and the 20 byte COFF
+            # file header. Its first field is the magic, 0x10b for PE32 and
+            # 0x20b for PE32+.
+            file.seek(offset + 4 + 20)
+            magic = file.read(2)
+            return magic in (b"\x0b\x01", b"\x0b\x02")
+    except OSError:
+        return False
+
+
 def option_from_config(name: str, config_path: List[str]) -> str:
     value = config(*config_path)
     if value is None:
@@ -697,6 +728,35 @@ def install_bootloader() -> None:
                 print("error: failed to sign limine", file=sys.stderr)
                 sys.exit(1)
 
+            if config("secureBoot", "signAdditionalFiles", "enable"):
+                skip = config("secureBoot", "signAdditionalFiles", "skip")
+
+                for additional_file in config("additionalFiles"):
+                    if additional_file in skip:
+                        print(f"skipping signing of {additional_file}")
+                        continue
+
+                    path = os.path.join(str(config("efiMountPoint")), additional_file)
+
+                    # Only PE/COFF images can be signed. Anything else is left
+                    # alone instead of failing the installation, as additional
+                    # files are not necessarily meant to be bootable.
+                    if not is_pe_coff_image(path):
+                        print(
+                            f"skipping signing of {additional_file}: not a PE/COFF image"
+                        )
+                        continue
+
+                    print(f"signing {additional_file}...")
+                    try:
+                        subprocess.run([sbctl, "sign", path], check=True)
+                    except (subprocess.CalledProcessError, OSError):
+                        print(
+                            f"error: failed to sign {additional_file}",
+                            file=sys.stderr,
+                        )
+                        sys.exit(1)
+
         if not config("efiRemovable") and not config("canTouchEfiVariables"):
             print(
                 "warning: boot.loader.efi.canTouchEfiVariables is set to false while boot.loader.limine.efiInstallAsRemovable.\n  This may render the system unbootable."
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 4be3063674fe..f12202aa3d20 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -254,6 +254,40 @@ in
         };
       };
 
+      signAdditionalFiles = {
+        enable = lib.mkEnableOption null // {
+          default = cfg.secureBoot.enable;
+          defaultText = lib.literalExpression "boot.loader.limine.secureBoot.enable";
+          description = ''
+            Whether to sign the files listed in
+            {option}`boot.loader.limine.additionalFiles` with
+            {command}`sbctl` `sign` while installing the bootloader.
+
+            Files referenced by {option}`boot.loader.limine.extraEntries` are
+            executed by Limine itself and therefore have to be signed for
+            Secure Boot to allow booting them.
+
+            Only PE/COFF images can be signed. Files which are not detected as
+            such, e.g. firmware modules or other data files, are left untouched
+            automatically and do not need to be listed in
+            {option}`boot.loader.limine.secureBoot.signAdditionalFiles.skip`.
+          '';
+        };
+
+        skip = lib.mkOption {
+          default = [ ];
+          example = lib.literalExpression ''[ "efi/memtest86/memtest86.efi" ]'';
+          type = lib.types.listOf lib.types.str;
+          description = ''
+            Destination paths, relative to {file}`/boot`, of files listed in
+            {option}`boot.loader.limine.additionalFiles` which must not be
+            signed, even if they are signable PE/COFF images. This is meant for
+            files which are already signed by their vendor and should keep
+            their original signature.
+          '';
+        };
+      };
+
       sbctl = lib.mkPackageOption pkgs "sbctl" { };
     };
 
@@ -491,6 +525,15 @@ in
           assertion = !cfg.enableEditor;
           message = "Editor is unconditionally disabled by Limine.";
         }
+        {
+          assertion = lib.all (
+            path: builtins.hasAttr path cfg.additionalFiles
+          ) cfg.secureBoot.signAdditionalFiles.skip;
+          message = ''
+            Every entry in boot.loader.limine.secureBoot.signAdditionalFiles.skip
+            must be a key of boot.loader.limine.additionalFiles.
+          '';
+        }
       ];
 
       boot.loader.limine.enrollConfig = true;
diff --git a/nixos/tests/limine/secure-boot.nix b/nixos/tests/limine/secure-boot.nix
index 0bba286abb60..518d5df592f5 100644
--- a/nixos/tests/limine/secure-boot.nix
+++ b/nixos/tests/limine/secure-boot.nix
@@ -11,7 +11,12 @@
     "x86_64-linux"
   ];
   nodes.machine =
-    { pkgs, ... }:
+    { lib, pkgs, ... }:
+    let
+      # An unsigned EFI binary, signed by the bootloader installer below.
+      unsignedEfi = "${pkgs.limine}/share/limine/BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI";
+      notAnEfiBinary = pkgs.writeText "not-an-efi-binary" "definitely not a PE file";
+    in
     {
       virtualisation.useBootLoader = true;
       virtualisation.useEFIBoot = true;
@@ -27,20 +32,53 @@
       boot.loader.limine.secureBoot.autoEnrollKeys.extraArgs = [ "--yes-this-might-brick-my-machine" ];
       boot.loader.timeout = 0;
 
+      boot.loader.limine.additionalFiles = {
+        # signed automatically, it is a PE/COFF image
+        "efi/additional/unsigned.efi" = unsignedEfi;
+        # left alone automatically, it is not a PE/COFF image
+        "efi/additional/not-an-efi-binary" = notAnEfiBinary;
+        # left alone explicitly, even though it could be signed
+        "efi/additional/explicitly-skipped.efi" = unsignedEfi;
+      };
+      boot.loader.limine.secureBoot.signAdditionalFiles.skip = [
+        "efi/additional/explicitly-skipped.efi"
+      ];
+
       services.fwupd.enable = true;
 
-      environment.systemPackages = [ pkgs.mokutil ];
+      environment.systemPackages = [
+        pkgs.mokutil
+        pkgs.sbctl
+      ];
     };
 
-  testScript = ''
-    machine.start()
-    assert "SecureBoot enabled" in machine.succeed("mokutil --sb-state")
-
-    # fwupd is D-Bus activated, so the signing unit only runs on demand.
-    machine.succeed("systemctl start fwupd.service")
-    machine.wait_for_unit("fwupd-efi.service")
-    # the unsigned app is copied in by the fwupd module, the signed one added here
-    machine.succeed("ls /run/fwupd-efi/fwupd*.efi")
-    machine.succeed("ls /run/fwupd-efi/fwupd*.efi.signed")
-  '';
+  testScript =
+    let
+      signed = "/boot/efi/additional/unsigned.efi";
+      notSignable = "/boot/efi/additional/not-an-efi-binary";
+      explicitlySkipped = "/boot/efi/additional/explicitly-skipped.efi";
+      unsignedEfi = pkgs.limine + "/share/limine/BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI";
+    in
+    ''
+      machine.start()
+      assert "SecureBoot enabled" in machine.succeed("mokutil --sb-state")
+
+      # fwupd is D-Bus activated, so the signing unit only runs on demand.
+      machine.succeed("systemctl start fwupd.service")
+      machine.wait_for_unit("fwupd-efi.service")
+      # the unsigned app is copied in by the fwupd module, the signed one added here
+      machine.succeed("ls /run/fwupd-efi/fwupd*.efi")
+      machine.succeed("ls /run/fwupd-efi/fwupd*.efi.signed")
+
+      # a PE/COFF image is signed automatically
+      assert '"is_signed": 1' in machine.succeed("sbctl verify --json ${signed}")
+
+      # a file which is not a PE/COFF image is left alone instead of failing,
+      # and is still copied over verbatim
+      assert machine.succeed("cat ${notSignable}").strip() == "definitely not a PE file"
+
+      # a PE/COFF image in the skip list is left alone, so it stays byte for
+      # byte identical to the source it was copied from
+      machine.succeed("cmp ${explicitlySkipped} ${unsignedEfi}")
+    '';
 }
