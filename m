From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/61] nixos/filesystems: Drop systemd stage 1 condition
Date: Mon, 12 Oct 2026 01:05:58 +0000
Message-ID: <573038.patch.a71ab9cf48d0@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/a71ab9cf48d045c978b32edaba00699629e0e760
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index c2798d38ac02..9a06dd0b6d41 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -4,7 +4,7 @@
   pkgs,
   utils,
   ...
-}@moduleArgs:
+}:
 let
   inherit (lib)
     any
@@ -236,11 +236,9 @@ let
           (mkIf config.autoResize [ "x-systemd.growfs" ])
           (mkIf config.autoFormat [ "x-systemd.makefs" ])
           (mkIf (utils.fsNeededForBoot config) [ "x-initrd.mount" ])
-          (mkIf
-            # With scripted stage 1, depends is implemented by sorting 'config.system.build.fileSystems'
-            (lib.length config.depends > 0 && (inInitrd -> moduleArgs.config.boot.initrd.systemd.enable))
-            (map (x: "x-systemd.requires-mounts-for=${optionalString inInitrd "/sysroot"}${x}") config.depends)
-          )
+          (mkIf (lib.length config.depends > 0) (
+            map (x: "x-systemd.requires-mounts-for=${optionalString inInitrd "/sysroot"}${x}") config.depends
+          ))
         ];
 
     };
