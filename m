From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.optee: mark broken on aarch64
Date: Sun, 22 Mar 2026 17:53:47 +0000
Message-ID: <502257.patch.a391f3fc6beb@nixpkgs.nixlore.dev>
In-Reply-To: <502257@nixpkgs.nixlore.dev>
References: <502257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502257/commits/a391f3fc6bebb7aa427656417d5041364c40bb32
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been broken on Hydra since November 2025.
---
 nixos/tests/optee.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/optee.nix b/nixos/tests/optee.nix
index f9e0bdd2f0f2..2d7c80bda78c 100644
--- a/nixos/tests/optee.nix
+++ b/nixos/tests/optee.nix
@@ -2,8 +2,9 @@
 {
   name = "optee";
 
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ jmbaur ];
+  meta = {
+    maintainers = with lib.maintainers; [ jmbaur ];
+    broken = pkgs.stdenv.hostPlatform.isAarch64;
   };
 
   nodes.machine =
