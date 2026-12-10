From: "LucasClarke" <125113849+lucasbclarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/editors/vim/plugins/overrides.nix
Date: Thu, 10 Dec 2026 19:36:51 +0000
Message-ID: <600468.patch.0f395a10cbd3@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/0f395a10cbd3fe1f010e9208838a20330269bea4
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210193651.fuY4d8te9V98jDbsoHE3NhB9Yw8rHx3hlPhyvMTfGHM@z>

Co-authored-by: Perchun Pak <github@perchun.it>
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d4579c927eb1..e3879e22d6f8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3348,6 +3348,10 @@ assertNoAdditions {
   });
 
   nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs (old: {
+    dependencies = with self; [
+      nvim-dap
+      nvim-treesitter
+    ];
     buildPhase = ''
       runHook preBuild
       mkdir -p parser
