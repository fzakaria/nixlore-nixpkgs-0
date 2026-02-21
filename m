From: "Craig Furman" <craig@craigfurman.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.telescope-nvim: add plenary-nvim dependency
Date: Sat, 21 Feb 2026 12:17:47 +0000
Message-ID: <492746.patch.bfdc05a33f5c@nixpkgs.nixlore.dev>
In-Reply-To: <492746@nixpkgs.nixlore.dev>
References: <492746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492746/commits/bfdc05a33f5cec68bb0fd4bff967b802117a0f35
X-GitHub-Login: craigfurman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 9735adc0505a..c472946895b5 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3640,6 +3640,10 @@ assertNoAdditions {
     ];
   };
 
+  telescope-nvim = super.telescope-nvim.overrideAttrs {
+    dependencies = [ self.plenary-nvim ];
+  };
+
   telescope-project-nvim = super.telescope-project-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
   };
