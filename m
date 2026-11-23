From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] vimPlugins.srcery-vim: drop redundant license override
Date: Mon, 23 Nov 2026 10:46:23 +0000
Message-ID: <592074.patch.a3fa5cc89bda@nixpkgs.nixlore.dev>
In-Reply-To: <592074@nixpkgs.nixlore.dev>
References: <592074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592074/commits/a3fa5cc89bda2a4f44779572aa1324236e9caeb7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub now detects the upstream MIT license after
srcery-colors/srcery-vim#160, so vimPluginsUpdater emits MIT in
generated.nix and the manual override in overrides.nix is no longer
needed.

https://github.com/srcery-colors/srcery-vim/pull/160
---
 pkgs/applications/editors/vim/plugins/generated.nix | 2 +-
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ------
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 16e8eec9fc97..65d955dc53c3 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -16994,7 +16994,7 @@ final: prev: {
       hash = "sha256-hkv+Bf/k65elRPdtkJh0JdBGPNAlKET3FCp0a9l3N7Q=";
     };
     meta.homepage = "https://github.com/srcery-colors/srcery-vim/";
-    meta.license = unfree;
+    meta.license = getLicenseFromSpdxId "MIT";
     meta.hydraPlatforms = [ ];
   };
 
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a1d46e7bb5ed..25076d25a338 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4346,12 +4346,6 @@ assertNoAdditions {
     }
   );
 
-  srcery-vim = super.srcery-vim.overrideAttrs (old: {
-    meta = old.meta // {
-      license = lib.licenses.mit;
-    };
-  });
-
   starrynight = super.starrynight.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.vim;
