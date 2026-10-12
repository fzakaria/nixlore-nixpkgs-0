From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/61] nixos/repart: Drop systemd stage 1 assertion
Date: Mon, 12 Oct 2026 01:05:52 +0000
Message-ID: <573038.patch.43d670bd6f33@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/43d670bd6f3381518c9774917a69968cc124e48a
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/repart.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/repart.nix b/nixos/modules/system/boot/systemd/repart.nix
index 2126464c5250..56daa273a009 100644
--- a/nixos/modules/system/boot/systemd/repart.nix
+++ b/nixos/modules/system/boot/systemd/repart.nix
@@ -141,15 +141,7 @@ in
   };
 
   config = lib.mkIf (cfg.enable || initrdCfg.enable) {
-    assertions = [
-      {
-        assertion = initrdCfg.enable -> config.boot.initrd.systemd.enable;
-        message = ''
-          'boot.initrd.systemd.repart.enable' requires 'boot.initrd.systemd.enable' to be enabled.
-        '';
-      }
-    ]
-    ++ partitionAssertions;
+    assertions = partitionAssertions;
 
     # systemd-repart uses loopback devices for partition creation
     boot.initrd.availableKernelModules = lib.optional initrdCfg.enable "loop";
