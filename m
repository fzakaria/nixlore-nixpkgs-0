From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.codesnap-nvim: 2.1.0 -> 2.1.1
Date: Tue, 15 Sep 2026 09:07:39 +0000
Message-ID: <563520.patch.427230706f7e@nixpkgs.nixlore.dev>
In-Reply-To: <563520@nixpkgs.nixlore.dev>
References: <563520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563520/commits/427230706f7e0a1c562046b477a3e2f84f5c1e66
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistricky/codesnap.nvim/compare/v2.1.0...v2.1.1

Changelog: https://github.com/mistricky/codesnap.nvim/releases/tag/v2.1.1
---
 .../vim/plugins/non-generated/codesnap-nvim/default.nix     | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix
index 6c1e48b39182..f1605b7e8aba 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix
@@ -10,12 +10,12 @@
   nix-update-script,
 }:
 let
-  version = "2.1.0";
+  version = "2.1.1";
   src = fetchFromGitHub {
     owner = "mistricky";
     repo = "codesnap.nvim";
     tag = "v${version}";
-    hash = "sha256-HHBk6TgFPZ7zymzIFWWuGJAKrwKf4/PHNy9X+YnHBDE=";
+    hash = "sha256-lQxV0Ka/eU/226sbXa2bB/x39okyrKSNsRIBNZ/IaK4=";
   };
   codesnap-lib = rustPlatform.buildRustPackage {
     pname = "codesnap-lib";
@@ -52,6 +52,8 @@ vimUtils.buildVimPlugin {
   pname = "codesnap.nvim";
   inherit version src;
 
+  strictDeps = true;
+
   postPatch =
     let
       extension = if stdenv.hostPlatform.isDarwin then "dylib" else "so";
