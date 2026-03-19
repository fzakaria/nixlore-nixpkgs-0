From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/82] nixos/test-driver: improve overlapping machine name warning
Date: Thu, 19 Mar 2026 06:10:22 +0000
Message-ID: <501226.patch.1dbb1741f2ac@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/1dbb1741f2ac20c1a703c7db6d370d4031634160
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/driver.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index db56f55307c8..8a3f40e7c44a 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -43,7 +43,8 @@ let
       overlappingNames = lib.intersectLists vmMachineNames containerMachineNames;
     in
     assert (
-      lib.asserts.assertMsg (overlappingNames == [ ]) "vm names and container names must not overlap"
+      lib.asserts.assertMsg (overlappingNames == [ ])
+        "Names of QEMU VM nodes and systemd-nspawn containers must not overlap. Overlapping names: ${toString overlappingNames}"
     );
     vmMachineNames ++ containerMachineNames;
 
