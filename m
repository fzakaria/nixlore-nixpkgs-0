From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] vimPlugins.cmp-calc: add nvim-cmp to checkInputs
Date: Tue, 02 Jun 2026 17:54:12 +0000
Message-ID: <527228.patch.c01e72a50d5f@nixpkgs.nixlore.dev>
In-Reply-To: <527228@nixpkgs.nixlore.dev>
References: <527228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527228/commits/c01e72a50d5f7808de904eaf14ed9ef7979c3f14
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 2e8b18448b55..b5a519880435 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -668,6 +668,10 @@ assertNoAdditions {
     checkInputs = [ self.nvim-cmp ];
   };
 
+  cmp-calc = super.cmp-calc.overrideAttrs {
+    checkInputs = [ self.nvim-cmp ];
+  };
+
   cmp-clippy = super.cmp-clippy.overrideAttrs {
     checkInputs = [ self.nvim-cmp ];
     dependencies = with self; [
