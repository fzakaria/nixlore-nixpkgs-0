From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixosTests.initrd-secrets-changing: mark broken on aarch64
Date: Sun, 22 Mar 2026 17:53:46 +0000
Message-ID: <502257.patch.997dabcbe441@nixpkgs.nixlore.dev>
In-Reply-To: <502257@nixpkgs.nixlore.dev>
References: <502257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502257/commits/997dabcbe441495bb71e9863e2bd1a082e621606
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been broken on Hydra since at least 2024.
---
 nixos/tests/initrd-secrets-changing.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/initrd-secrets-changing.nix b/nixos/tests/initrd-secrets-changing.nix
index 1fa71a28872f..f0d6bc4c28b4 100644
--- a/nixos/tests/initrd-secrets-changing.nix
+++ b/nixos/tests/initrd-secrets-changing.nix
@@ -13,6 +13,7 @@ in
 
 testing.makeTest {
   name = "initrd-secrets-changing";
+  meta.broken = pkgs.stdenv.hostPlatform.isAarch64;
 
   nodes.machine =
     { ... }:
