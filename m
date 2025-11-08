From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.initrd-secrets.*: mark broken on aarch64-linux
Date: Sat, 08 Nov 2025 13:06:25 +0000
Message-ID: <459745.patch.e44b06c20253@nixpkgs.nixlore.dev>
In-Reply-To: <459745@nixpkgs.nixlore.dev>
References: <459745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459745/commits/e44b06c202533332deaa51e5e8744e64aca09052
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/initrd-secrets.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/initrd-secrets.nix b/nixos/tests/initrd-secrets.nix
index 6a506a1fb0b4..e19ac4d6f3dc 100644
--- a/nixos/tests/initrd-secrets.nix
+++ b/nixos/tests/initrd-secrets.nix
@@ -12,7 +12,10 @@ let
     testing.makeTest {
       name = "initrd-secrets-${compressor}";
 
-      meta.maintainers = [ ];
+      meta = {
+        maintainers = [ ];
+        broken = pkgs.stdenv.hostPlatform.isAarch64;
+      };
 
       nodes.machine =
         { ... }:
