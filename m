From: "lucasbclarke" <lucasbaileyclarke@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vimPlugins.nui-components-nvim: add nui-nvim dependency
Date: Thu, 10 Dec 2026 19:36:54 +0000
Message-ID: <600468.patch.8d2eb034238c@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/8d2eb034238c04ca1c314e106ae201a5efe8899d
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 8923d07de3f7..2942eed66c47 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3249,6 +3249,10 @@ assertNoAdditions {
     dependencies = [ self.aniseed ];
   };
 
+  nui-components-nvim = super.nui-components-nvim.overrideAttrs {
+    dependencies = [ self.nui-nvim ];
+  };
+
   nvchad = super.nvchad.overrideAttrs {
     # You've signed up for a distro, providing dependencies.
     dependencies = with self; [
