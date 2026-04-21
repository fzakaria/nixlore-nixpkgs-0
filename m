From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: fix duplicate names in type check
Date: Tue, 21 Apr 2026 06:47:41 +0000
Message-ID: <512000.patch.1ea251805978@nixpkgs.nixlore.dev>
In-Reply-To: <512000@nixpkgs.nixlore.dev>
References: <512000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512000/commits/1ea251805978d606d7707e84d12c1a662cfb94a8
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/lib/testing/driver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index c6802d61dd43..088737904fa7 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -36,7 +36,7 @@ let
   theOnlyMachine =
     let
       exactlyOneMachine = lib.length (lib.attrValues config.nodes) == 1;
-      allMachineNames = map (c: c.system.name) (lib.attrValues config.allMachines);
+      allMachineNames = lib.attrNames config.allMachines;
     in
     lib.optional (exactlyOneMachine && !lib.elem "machine" allMachineNames) "machine";
 
