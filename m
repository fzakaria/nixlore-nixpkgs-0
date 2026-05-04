From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/61] nixos/test-driver: fix duplicate names in type check
Date: Mon, 04 May 2026 20:33:49 +0000
Message-ID: <516623.patch.79100aff14e7@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/79100aff14e76a791c9bb2de0741fb629e887adc
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ignore the NixOS configuration's hostname and only use the test driver
attribute for the type hints. This allows for setting a different host
name than the node name in the test without trigggering type errors in
the typecheck phase.

co-authored-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/lib/testing/driver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 3b082140e935..7421c25b2fbd 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -36,7 +36,7 @@ let
       theOnlyMachine =
         let
           exactlyOneMachine = lib.length (lib.attrValues config.nodes) == 1;
-          allMachineNames = map (c: c.system.name) (lib.attrValues config.allMachines);
+          allMachineNames = lib.attrNames config.allMachines;
         in
         lib.optional (exactlyOneMachine && !lib.elem "machine" allMachineNames) "machine";
 
