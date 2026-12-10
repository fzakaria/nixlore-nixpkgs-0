From: "lucasbclarke" <lucasbaileyclarke@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vimPlugins.blender-nvim: add missing dependencies
Date: Thu, 10 Dec 2026 19:36:53 +0000
Message-ID: <600468.patch.5aba37085b9e@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/5aba37085b9e37e6a71cb1f2e6f8c4a86642a51c
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 37e9b6830d24..8923d07de3f7 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -380,6 +380,13 @@ assertNoAdditions {
     };
   });
 
+  blender-nvim = super.blender-nvim.overrideAttrs {
+    dependencies = with self; [
+      nui-nvim
+      nui-components-nvim
+    ];
+  };
+
   blink-calc = super.blink-calc.overrideAttrs {
     dependencies = [ self.blink-cmp ];
   };
