From: "Kisel13" <aleksei201122@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: filter-repo options
Date: Thu, 02 Apr 2026 16:04:30 +0000
Message-ID: <506051.patch.d0aca7c0be49@nixpkgs.nixlore.dev>
In-Reply-To: <506051@nixpkgs.nixlore.dev>
References: <506051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506051/commits/d0aca7c0be4923425262b197d11535fbc46d53f0
X-GitHub-Login: Kisel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/git.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index b9a4bb772df6..42e3bd00ceb5 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -85,6 +85,12 @@ in
         enablePureSSHTransfer = lib.mkEnableOption "Enable pure SSH transfer in server side by adding git-lfs-transfer to environment.systemPackages";
       };
 
+      filter-repo = {
+        enable = lib.mkEnableOption "git-filter-repo";
+
+        package = lib.mkPackageOption pkgs "git-filter-repo" { };
+      };
+
       attributes = lib.mkOption {
         type = lib.types.lines;
         default = "";
@@ -131,6 +137,11 @@ in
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
