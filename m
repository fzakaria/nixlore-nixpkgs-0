From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-lspconfig: patch the default command for flow
Date: Thu, 11 Dec 2025 23:42:16 +0000
Message-ID: <470013.patch.592729ef7fff@nixpkgs.nixlore.dev>
In-Reply-To: <470013@nixpkgs.nixlore.dev>
References: <470013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470013/commits/592729ef7fff9d706f4c65fe445df8f0dcccb8e8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 911d0e6f9fba..b14c1c782e6a 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2592,6 +2592,17 @@ assertNoAdditions {
     dependencies = [ self.plenary-nvim ];
   };
 
+  nvim-lspconfig = super.nvim-lspconfig.overrideAttrs {
+    # On nixpkgs, the flow package provides the `flow` executable.
+    # This patch thus changes the default for `cmd` to a more sensible value.
+    postPatch = ''
+      substituteInPlace lsp/flow.lua \
+        --replace-fail \
+          "cmd = { 'npx', '--no-install', 'flow', 'lsp' }," \
+          "cmd = { 'flow', 'lsp' },"
+    '';
+  };
+
   nvim-lsputils = super.nvim-lsputils.overrideAttrs {
     dependencies = [ self.popfix ];
   };
