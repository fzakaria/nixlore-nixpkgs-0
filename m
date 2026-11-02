From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests/systemd-initrd-luks-tpm2: test for ability to measure LUKS volume keys
Date: Mon, 02 Nov 2026 14:57:19 +0000
Message-ID: <582268.patch.abae798b6c9a@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268/commits/abae798b6c9a51649578030b929431606db15fe3
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-initrd-luks-tpm2.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd-initrd-luks-tpm2.nix b/nixos/tests/systemd-initrd-luks-tpm2.nix
index 3d1661564547..624caf276415 100644
--- a/nixos/tests/systemd-initrd-luks-tpm2.nix
+++ b/nixos/tests/systemd-initrd-luks-tpm2.nix
@@ -19,15 +19,25 @@
 
       boot.initrd.availableKernelModules = [ "tpm_tis" ];
 
-      environment.systemPackages = with pkgs; [ cryptsetup ];
+      environment.systemPackages = with pkgs; [
+        cryptsetup
+        tpm2-tools
+      ];
 
       specialisation.boot-luks.configuration = {
         boot.initrd.luks.devices = lib.mkVMOverride {
           cryptroot = {
             device = "/dev/vdb";
-            crypttabExtraOpts = [ "tpm2-device=auto" ];
+            crypttabExtraOpts = [
+              "tpm2-device=auto"
+              "tpm2-measure-pcr=yes"
+            ];
           };
         };
+        # The volume key measurement is only performed when the OS is explicitly
+        # marked as measured (or booted through a measuring kernel stub).
+        boot.kernelParams = [ "systemd.tpm2_measured_os=1" ];
+
         virtualisation.rootDevice = "/dev/mapper/cryptroot";
       };
     };
@@ -54,5 +64,11 @@
       # Boot and decrypt the disk
       machine.wait_for_unit("multi-user.target")
       assert "/dev/mapper/cryptroot on / type ext4" in machine.succeed("mount")
+
+      # The volume key has to be measured into PCR 15 through the
+      # io.systemd.PCRExtend socket during initrd.
+      machine.succeed("grep -q volume-key /run/log/systemd/tpm2-measure.log")
+      pcr = machine.succeed("tpm2_pcrread sha256:15")
+      assert "15: 0x0000000000000000000000000000000000000000000000000000000000000000" not in pcr, pcr
     '';
 }
