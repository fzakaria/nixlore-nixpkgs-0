From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.jj-nvim: remove assets instead of only installing lua/ content
Date: Sat, 14 Feb 2026 20:28:36 +0000
Message-ID: <490498.patch.0e0cbd3ef94e@nixpkgs.nixlore.dev>
In-Reply-To: <490498@nixpkgs.nixlore.dev>
References: <490498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490498/commits/0e0cbd3ef94ed423902b17881cf6f7f3df91a8d2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 0bcba2ef890f..fda447567957 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1619,9 +1619,8 @@ assertNoAdditions {
 
   jj-nvim = super.jj-nvim.overrideAttrs {
     # Don't install 30 MB of GIFs
-    installPhase = ''
-      mkdir $out
-      cp -r lua $out
+    postPatch = ''
+      rm -rf assets/
     '';
   };
 
