From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] nixos/test/gocryptfs: enable fuse
Date: Tue, 23 Jun 2026 12:30:39 +0000
Message-ID: <534570.patch.99ed707074f5@nixpkgs.nixlore.dev>
In-Reply-To: <534570@nixpkgs.nixlore.dev>
References: <534570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534570/commits/99ed707074f5a579998e1072a3b83fd9f9d16e97
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gocryptfs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/gocryptfs.nix b/nixos/tests/gocryptfs.nix
index d0e5df5e40b5..763e1c1407fa 100644
--- a/nixos/tests/gocryptfs.nix
+++ b/nixos/tests/gocryptfs.nix
@@ -13,6 +13,8 @@
         pkgs.openssl
       ];
 
+      programs.fuse.enable = true;
+
       specialisation.fstab-test.configuration = {
         # This can't be fileSytems, as the qemu machinery doesn't honor it.
         virtualisation.fileSystems."/plain" = {
