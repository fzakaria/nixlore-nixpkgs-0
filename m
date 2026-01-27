From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/git: support system-wide gitattributes
Date: Tue, 27 Jan 2026 18:56:07 +0000
Message-ID: <484471.patch.0ca83066d160@nixpkgs.nixlore.dev>
In-Reply-To: <484471@nixpkgs.nixlore.dev>
References: <484471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484471/commits/0ca83066d1604189d71b82cca4ff69347efa341e
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to configure system-wide diff, merge, etc. strategies.

Unfortunately, there's no equivalent for gitignore (without clobbering
`core.excludesFile`) .
---
 nixos/modules/programs/git.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index 90857863f69e..b9a4bb772df6 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -84,6 +84,20 @@ in
 
         enablePureSSHTransfer = lib.mkEnableOption "Enable pure SSH transfer in server side by adding git-lfs-transfer to environment.systemPackages";
       };
+
+      attributes = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        example = "*.pdf diff=pdf";
+        description = ''
+          Assign git attributes to files (one pattern per line):
+
+              PATTERN1 ATTR1 ATTR2 ...
+
+          Blank lines and lines beginning with # are ignored. See
+          {manpage}`gitattributes(5)` for more information.
+        '';
+      };
     };
   };
 
@@ -93,6 +107,10 @@ in
       environment.etc.gitconfig = lib.mkIf (cfg.config != [ ]) {
         text = lib.concatMapStringsSep "\n" lib.generators.toGitINI cfg.config;
       };
+
+      environment.etc.gitattributes = lib.mkIf (cfg.attributes != "") {
+        text = cfg.attributes + "\n";
+      };
     })
     (lib.mkIf (cfg.enable && cfg.lfs.enable) {
       environment.systemPackages = lib.mkMerge [
