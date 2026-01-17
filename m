From: "Kisel13" <aleksei201122@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git: filter-repo options
Date: Sat, 17 Jan 2026 17:42:25 +0000
Message-ID: <481100.patch.c1848da48065@nixpkgs.nixlore.dev>
In-Reply-To: <481100@nixpkgs.nixlore.dev>
References: <481100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481100/commits/c1848da480650ab435bfefada1c5a22de4622abb
X-GitHub-Login: Kisel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/git.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index 90857863f69e..cd0fcd3d5d6f 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -84,6 +84,11 @@ in
 
         enablePureSSHTransfer = lib.mkEnableOption "Enable pure SSH transfer in server side by adding git-lfs-transfer to environment.systemPackages";
       };
+      filter-repo = {
+        enable = lib.mkEnableOption "git-filter-repo";
+
+        package = lib.mkPackageOption pkgs "git-filter-repo" { };
+      };
     };
   };
 
@@ -113,6 +118,11 @@ in
         source ${cfg.package}/share/bash-completion/completions/git-prompt.sh
       '';
     })
+    (lib.mkIf (cfg.enable && cfg.filter-repo.enable) {
+      environment.systemPackages = [
+        cfg.filter-repo.package
+      ];
+    })
   ];
 
   meta.maintainers = [ lib.maintainers.mushrowan ];
