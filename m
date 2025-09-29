From: "Mateus Auler" <mateus@auler.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-worktree-switcher: add package option
Date: Mon, 29 Sep 2025 00:20:35 +0000
Message-ID: <447031.patch.bcc9d03d40df@nixpkgs.nixlore.dev>
In-Reply-To: <447031@nixpkgs.nixlore.dev>
References: <447031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447031/commits/bcc9d03d40dfe373b3ed4630ae904432a55b37ad
X-GitHub-Login: mateusauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/git-worktree-switcher.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/git-worktree-switcher.nix b/nixos/modules/programs/git-worktree-switcher.nix
index c85ebfbd49cd..e96e57eeb0f2 100644
--- a/nixos/modules/programs/git-worktree-switcher.nix
+++ b/nixos/modules/programs/git-worktree-switcher.nix
@@ -12,17 +12,18 @@ let
     shell:
     if (shell == "fish") then
       ''
-        ${lib.getExe pkgs.git-worktree-switcher} init ${shell} | source
+        ${lib.getExe cfg.package} init ${shell} | source
       ''
     else
       ''
-        eval "$(${lib.getExe pkgs.git-worktree-switcher} init ${shell})"
+        eval "$(${lib.getExe cfg.package} init ${shell})"
       '';
 in
 {
   options = {
     programs.git-worktree-switcher = {
       enable = lib.mkEnableOption "git-worktree-switcher, switch between git worktrees with speed.";
+      package = lib.mkPackageOption pkgs "git-worktree-switcher" { };
     };
   };
 
