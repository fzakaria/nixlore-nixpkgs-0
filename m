From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/appliance-repart-image: fix
Date: Sun, 30 Nov 2025 21:01:59 +0000
Message-ID: <466659.patch.7e4500f6dd56@nixpkgs.nixlore.dev>
In-Reply-To: <466659@nixpkgs.nixlore.dev>
References: <466659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466659/commits/7e4500f6dd5694580ea86b9c4935d7eb85cac2ca
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/appliance-repart-image.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/appliance-repart-image.nix b/nixos/tests/appliance-repart-image.nix
index d35654c56a64..edad11043a84 100644
--- a/nixos/tests/appliance-repart-image.nix
+++ b/nixos/tests/appliance-repart-image.nix
@@ -118,11 +118,14 @@ in
       # Set NIX_DISK_IMAGE so that the qemu script finds the right disk image.
       os.environ['NIX_DISK_IMAGE'] = tmp_disk_image.name
 
-      os_release = machine.succeed("cat /etc/os-release")
-      assert 'IMAGE_ID="${imageId}"' in os_release
-      assert 'IMAGE_VERSION="${imageVersion}"' in os_release
-
-      bootctl_status = machine.succeed("bootctl status")
-      assert "Boot Loader Specification Type #2 (.efi)" in bootctl_status
+      with subtest("/etc/os-release contains the right fileds"):
+        os_release = machine.succeed("cat /etc/os-release")
+        t.assertIn('IMAGE_ID="${imageId}"', os_release)
+        t.assertIn('IMAGE_VERSION="${imageVersion}"', os_release)
+
+      with subtest("Bootctl reports the right boot loader type"):
+        bootctl_status = machine.succeed("bootctl status")
+        print(bootctl_status)
+        t.assertIn("Boot Loader Specification Type #2", bootctl_status)
     '';
 }
