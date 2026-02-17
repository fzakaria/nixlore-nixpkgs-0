From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test/hibernate: fix test
Date: Tue, 17 Feb 2026 21:38:34 +0000
Message-ID: <491515.patch.9c8ab5011772@nixpkgs.nixlore.dev>
In-Reply-To: <491515@nixpkgs.nixlore.dev>
References: <491515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491515/commits/9c8ab50117728e9b8f4c2c398b64e2b4e1dffe18
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test was failing since https://github.com/NixOS/nixpkgs/pull/488429
due to the conflicts property on the backdoor keeping it from being
restarted. From systemd's perspective both the stop and the start would
happen in the same transaction, and it doesn't like that.
This is fixed by instead shutting down the backdoor using a power-down
command.
---
 nixos/tests/hibernate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index 1bd229238587..9b840a4e14da 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -25,7 +25,7 @@ makeTest {
           ./common/auto-format-root-device.nix
         ];
 
-        systemd.services.backdoor.conflicts = [ "sleep.target" ];
+        powerManagement.powerDownCommands = "systemctl --no-block stop backdoor.service";
         powerManagement.resumeCommands = "systemctl --no-block restart backdoor.service";
 
         virtualisation.emptyDiskImages = [ (2 * config.virtualisation.memorySize) ];
