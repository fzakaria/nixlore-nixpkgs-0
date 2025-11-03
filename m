From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: fix swap-random-encryption
Date: Mon, 03 Nov 2025 03:51:20 +0000
Message-ID: <457974.patch.0dadfcda3949@nixpkgs.nixlore.dev>
In-Reply-To: <457974@nixpkgs.nixlore.dev>
References: <457974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457974/commits/0dadfcda394976839e19b12dc78c9926b0c7aff3
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It parses cryptsetup cli output and the format changed.
---
 nixos/tests/swap-random-encryption.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/swap-random-encryption.nix b/nixos/tests/swap-random-encryption.nix
index 0b88c21654ca..80601e89d108 100644
--- a/nixos/tests/swap-random-encryption.nix
+++ b/nixos/tests/swap-random-encryption.nix
@@ -78,7 +78,7 @@
       if not any(cipher_pattern.fullmatch(line) for line in results):
         raise Exception ("swap device encryption does not use the cipher specified in the configuration")
 
-      key_size_pattern = re.compile(r"\s*keysize:\s+512\s+bits\s*")
+      key_size_pattern = re.compile(r"\s*keysize:\s+512\s+\[?bits\]?\s*")
       if not any(key_size_pattern.fullmatch(line) for line in results):
         raise Exception ("swap device encryption does not use the key size specified in the configuration")
   '';
