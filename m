From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.jupynvim: 0.4.5 -> 0.4.6
Date: Tue, 20 Oct 2026 22:31:17 +0000
Message-ID: <576577.patch.4d7789848e2a@nixpkgs.nixlore.dev>
In-Reply-To: <576577@nixpkgs.nixlore.dev>
References: <576577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576577/commits/4d7789848e2adda76ba43f8813b4d67000d92e25
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/jupynvim/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix
index bc528d160b39..8469d37d2a54 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix
@@ -6,12 +6,12 @@
   vimUtils,
 }:
 let
-  version = "0.4.5";
+  version = "0.4.6";
   src = fetchFromGitHub {
     owner = "sheng-tse";
     repo = "jupynvim";
     tag = "v${version}";
-    hash = "sha256-G8vyhsTfHtbE7foqj1HNJNMg3TYeO/Nd4ofRS+SVPUo=";
+    hash = "sha256-EQMjMlYd6x6E59JQ1EUFSXK5CYv8I87TqMWsNKanE/c=";
   };
   jupynvim-core = rustPlatform.buildRustPackage {
     pname = "jupynvim-core";
@@ -19,7 +19,7 @@ let
 
     sourceRoot = "${src.name}/core";
 
-    cargoHash = "sha256-7zMuo7evZrer8CXAwbrZtLv/LdOuoZK95sMgyqs5P0I=";
+    cargoHash = "sha256-oYUd62xmJ/MwRwGpfRmsnRgW6ggllOHzoczeVXV5hNE=";
 
     meta.mainProgram = "jupynvim-core";
   };
@@ -33,7 +33,7 @@ vimUtils.buildVimPlugin {
   postInstall = ''
     rm -rf $out/core
     substituteInPlace $out/lua/jupynvim/backend/connect.lua \
-      --replace-fail 'M._plugin_root() .. "/core/target/release/jupynvim-core"' \
+      --replace-fail 'root .. "/core/target/release/jupynvim-core"' \
                      '"${lib.getExe jupynvim-core}"'
   '';
 
