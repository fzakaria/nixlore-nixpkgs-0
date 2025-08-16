From: "Michael Hollingworth" <8094643+M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] (vimPlugins.nvzone-minty): fix pname
Date: Sat, 16 Aug 2025 10:27:56 +0000
Message-ID: <434195.patch.73d909b04f54@nixpkgs.nixlore.dev>
In-Reply-To: <434195@nixpkgs.nixlore.dev>
References: <434195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434195/commits/73d909b04f542bf5b51927e9366c88990862453f
X-GitHub-Login: M3L6H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvzone plugins were named with an `nvzone` prefix due to how generic the individual plugins are: NixOS#357120 This caused their pnames to also have an `nvzone` prefix. However, plugin managers like Lazy.nvim expect pname to match the name of the git repository, hence the override of pname in this commit.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 7b96574d6ae7..07904e06871f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2781,11 +2781,13 @@ in
   };
 
   nvzone-minty = super.nvzone-minty.overrideAttrs {
+    # Plugin managers like Lazy.nvim expect pname to match the name of the git repository
+    pname = "minty";
     dependencies = [ self.nvzone-volt ];
   };
 
   nvzone-typr = super.nvzone-typr.overrideAttrs {
-    # Plugin managers like Lazy.nvim expect pname to maych the name of the git repository
+    # Plugin managers like Lazy.nvim expect pname to match the name of the git repository
     pname = "typr";
     dependencies = [ self.nvzone-volt ];
   };
