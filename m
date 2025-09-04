From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.optee: use overrideAttrs for ATF
Date: Thu, 04 Sep 2025 07:31:05 +0000
Message-ID: <440077.patch.362f5d1fa0b2@nixpkgs.nixlore.dev>
In-Reply-To: <440077@nixpkgs.nixlore.dev>
References: <440077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440077/commits/362f5d1fa0b20a440a2535382254feb3011c9bb0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/optee.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/optee.nix b/nixos/tests/optee.nix
index f35f075e882a..0404e42a1d16 100644
--- a/nixos/tests/optee.nix
+++ b/nixos/tests/optee.nix
@@ -21,8 +21,8 @@ import ./make-test-python.nix (
           '';
         });
 
-        bios = armTrustedFirmwareQemu.override {
-          extraMakeFlags = [
+        bios = armTrustedFirmwareQemu.overrideAttrs (old: {
+          makeFlags = old.makeFlags ++ [
             "SPD=opteed"
             "BL32=${opteeQemuAarch64}/tee-header_v2.bin"
             "BL32_EXTRA1=${opteeQemuAarch64}/tee-pager_v2.bin"
@@ -36,10 +36,11 @@ import ./make-test-python.nix (
             "build/qemu/release/fip.bin"
           ];
           postInstall = ''
+            ${old.postInstall or ""}
             dd if=$out/bl1.bin of=$out/bios.bin bs=4096 conv=notrunc
             dd if=$out/fip.bin of=$out/bios.bin seek=64 bs=4096 conv=notrunc
           '';
-        };
+        });
       in
       {
         virtualisation = {
