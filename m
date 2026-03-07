From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixosTests.initrd-secrets-changing: enable EFI to fix aarch64
Date: Sat, 07 Mar 2026 04:52:14 +0000
Message-ID: <497449.patch.0109629583ad@nixpkgs.nixlore.dev>
In-Reply-To: <497449@nixpkgs.nixlore.dev>
References: <497449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497449/commits/0109629583ad4b8b97f0242569292ecf449d4331
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/initrd-secrets-changing.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/initrd-secrets-changing.nix b/nixos/tests/initrd-secrets-changing.nix
index 1fa71a28872f..fec877b7c923 100644
--- a/nixos/tests/initrd-secrets-changing.nix
+++ b/nixos/tests/initrd-secrets-changing.nix
@@ -18,6 +18,7 @@ testing.makeTest {
     { ... }:
     {
       virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
 
       boot.loader.grub.device = "/dev/vda";
 
