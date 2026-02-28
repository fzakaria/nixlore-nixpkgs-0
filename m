From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.initrd-secrets-changing.*: mark tests broken on aarch64-linux
Date: Sat, 28 Feb 2026 22:07:17 +0000
Message-ID: <495326.patch.08c5b2645133@nixpkgs.nixlore.dev>
In-Reply-To: <495326@nixpkgs.nixlore.dev>
References: <495326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495326/commits/08c5b26451337a4a38f4bc129570545212c84073
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as nixosTests.initrd-secrets.*
---
 nixos/tests/initrd-secrets-changing.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/initrd-secrets-changing.nix b/nixos/tests/initrd-secrets-changing.nix
index 1fa71a28872f..1d1569555c5d 100644
--- a/nixos/tests/initrd-secrets-changing.nix
+++ b/nixos/tests/initrd-secrets-changing.nix
@@ -14,6 +14,11 @@ in
 testing.makeTest {
   name = "initrd-secrets-changing";
 
+  meta = {
+    maintainers = [ ];
+    broken = pkgs.stdenv.hostPlatform.isAarch64;
+  };
+
   nodes.machine =
     { ... }:
     {
