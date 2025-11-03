From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter: 2025-05-24 -> 2025-11-02
Date: Mon, 03 Nov 2025 09:14:39 +0000
Message-ID: <458041.patch.1c2c55a552fe@nixpkgs.nixlore.dev>
In-Reply-To: <458041@nixpkgs.nixlore.dev>
References: <458041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458041/commits/1c2c55a552fe8f31fad2500e683bc1756dcba19e
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix         | 6 +++---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix       | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 6606a112481e..815dafb02bca 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11766,12 +11766,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "2025-05-24";
+    version = "2025-11-02";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "42fc28ba918343ebfd5565147a42a26580579482";
-      sha256 = "1ck1qslxwi18qxrga68blvk1dg9j4jn65xiw8snq5pk06waksnq9";
+      rev = "55820833a32c61a423587e2826c5b59577aaddbb";
+      sha256 = "082vqrnm46ydh7ir957l2n5izl4fpi73nkq99kpjlyq2zildiyfr";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.hydraPlatforms = [ ];
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 9b5592b99b98..7626cd6d5b20 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -65,9 +65,9 @@ let
 in
 
 {
-  postPatch = ''
-    rm -r parser
-  '';
+  runtimeDeps = [ tree-sitter ];
+
+  nvimSkipModules = [ "nvim-treesitter._meta.parsers" ];
 
   passthru = (super.nvim-treesitter.passthru or { }) // {
     inherit
