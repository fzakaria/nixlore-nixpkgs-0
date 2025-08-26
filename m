From: "Daniel" <dw@dwinkler.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable fzf-lua picker for CodeCompanion on Darwin platforms
Date: Tue, 26 Aug 2025 00:46:53 +0000
Message-ID: <436959.patch.42b41355a5b6@nixpkgs.nixlore.dev>
In-Reply-To: <436959@nixpkgs.nixlore.dev>
References: <436959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436959/commits/42b41355a5b62cbd49211e81c1297ee18d493a5e
X-GitHub-Login: dwinkler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fzf-lua throws `address already in use` on Darwin

see: https://github.com/NixOS/nixpkgs/issues/431458
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 001f8138a7ac..5cab5e653a1a 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -655,10 +655,14 @@ in
       blink-cmp
       nvim-cmp
       # Optional pickers
-      fzf-lua
       mini-nvim
       snacks-nvim
       telescope-nvim
+    ] ++ lib.optionals !stdenv.hostPlatform.isDarwin [
+      #FIXME: https://github.com/NixOS/nixpkgs/issues/431458
+      # fzf-lua throws `address already in use` on darwin      
+      # Optional pickers
+      fzf-lua
     ];
     dependencies = [ self.plenary-nvim ];
     nvimSkipModules = [
@@ -667,6 +671,10 @@ in
       "codecompanion.actions.init"
       # Test
       "minimal"
+    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      #FIXME: https://github.com/NixOS/nixpkgs/issues/431458
+      # fzf-lua throws `address already in use` on darwin
+      "codecompanion.providers.actions.fzf_lua"
     ];
   };
 
