From: "GDBlaster" <65135527+GDBlaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh: Delay run on boot so clean service doesnt make the boot process wait for it
Date: Thu, 07 Aug 2025 14:45:36 +0000
Message-ID: <431770.patch.bfa19339391c@nixpkgs.nixlore.dev>
In-Reply-To: <431770@nixpkgs.nixlore.dev>
References: <431770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431770/commits/bfa19339391ccb59972b8874b13644253a145c66
X-GitHub-Login: GDBlaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix formatting

Co-authored-by: Acid Bong <acidbong@tilde.club>

changed target to multi-user
---
 nixos/modules/programs/nh.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index fd9229bd71d1..f50e7a9dcea9 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -99,6 +99,7 @@ in
         script = "exec ${lib.getExe cfg.package} clean all ${cfg.clean.extraArgs}";
         startAt = cfg.clean.dates;
         path = [ config.nix.package ];
+        after = [ "multi-user.target" ];
         serviceConfig.Type = "oneshot";
       };
 
