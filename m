From: "m3l6h" <8094643+M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] (vimPlugins.nvzone-volt): fix pname
Date: Sat, 16 Aug 2025 10:27:53 +0000
Message-ID: <434195.patch.011a435bd281@nixpkgs.nixlore.dev>
In-Reply-To: <434195@nixpkgs.nixlore.dev>
References: <434195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434195/commits/011a435bd281c2abd5e24b57b82d630111b548d8
X-GitHub-Login: M3L6H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvzone plugins were named with an `nvzone` prefix due to how generic
the individual plugins are: https://github.com/NixOS/nixpkgs/pull/357120
This caused their pnames to also have an `nvzone` prefix. However,
plugin managers like Lazy.nvim expect pname to match the name of the git
repository, hence the override of pname in this commit.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index eca499288cb4..7fa406a6a28c 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2786,6 +2786,11 @@ in
     dependencies = [ self.nvzone-volt ];
   };
 
+  nvzone-volt = super.nvzone-volt.overrideAttrs {
+    # Plugin managers like Lazy.nvim expect pname to match the name of the git repository
+    pname = "volt";
+  };
+
   obsidian-nvim = super.obsidian-nvim.overrideAttrs {
     checkInputs = with self; [
       # Optional pickers
