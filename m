From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.jj-nvim: reduce install size
Date: Sat, 14 Feb 2026 11:59:40 +0000
Message-ID: <490364.patch.870b84a6365b@nixpkgs.nixlore.dev>
In-Reply-To: <490364@nixpkgs.nixlore.dev>
References: <490364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490364/commits/870b84a6365bb09af15e0df287f1fa4706dd32fe
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repo contains 30 MB of GIFs. We don't need them.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 482ab91bc426..0bcba2ef890f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1617,6 +1617,14 @@ assertNoAdditions {
     dependencies = [ self.lush-nvim ];
   };
 
+  jj-nvim = super.jj-nvim.overrideAttrs {
+    # Don't install 30 MB of GIFs
+    installPhase = ''
+      mkdir $out
+      cp -r lua $out
+    '';
+  };
+
   jupytext-nvim = super.jupytext-nvim.overrideAttrs {
     passthru.python3Dependencies = ps: [ ps.jupytext ];
   };
