From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.seatd: test service readiness
Date: Wed, 27 May 2026 11:30:33 +0000
Message-ID: <524815.patch.b122c4f078d1@nixpkgs.nixlore.dev>
In-Reply-To: <524815@nixpkgs.nixlore.dev>
References: <524815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524815/commits/b122c4f078d122c94ce3c0af8c8838c0e317cd83
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would have prevented the regression fixed by 09384d7270ee ("Revert
"sdnotify-wrapper: drop"").
---
 nixos/tests/seatd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/seatd.nix b/nixos/tests/seatd.nix
index 117c1ea4be50..f8a88a1cb9ef 100644
--- a/nixos/tests/seatd.nix
+++ b/nixos/tests/seatd.nix
@@ -50,6 +50,7 @@ in
     };
 
   testScript = ''
+    machine.wait_for_unit("seatd.service")
     machine.wait_for_file("/tmp/foot_started")
     machine.succeed("test $(seatd-client-pid) = $(pgrep dwl)")
   '';
