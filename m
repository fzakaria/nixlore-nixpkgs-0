From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.sniprun: 1.3.20 -> 1.3.21
Date: Tue, 30 Dec 2025 11:21:02 +0000
Message-ID: <475282.patch.0caba48b4a2b@nixpkgs.nixlore.dev>
In-Reply-To: <475282@nixpkgs.nixlore.dev>
References: <475282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475282/commits/0caba48b4a2b53adf731f95ab832cb03eeed7de8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/michaelb/sniprun/compare/v1.3.20...v1.3.21

Changelog: https://github.com/michaelb/sniprun/blob/v1.3.21/CHANGELOG.md
---
 .../editors/vim/plugins/non-generated/sniprun/default.nix  | 6 +++---
 .../vim/plugins/non-generated/sniprun/fix-paths.patch      | 7 +++----
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
index 60ce3afce38b..80ea598076a8 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
@@ -18,18 +18,18 @@
   nix-update-script,
 }:
 let
-  version = "1.3.20";
+  version = "1.3.21";
   src = fetchFromGitHub {
     owner = "michaelb";
     repo = "sniprun";
     tag = "v${version}";
-    hash = "sha256-z8viNr1TBGfWqgjfZKYJTEa1/KytKBmLbqcQrAiTZyc=";
+    hash = "sha256-L/OTi6vHyfcvlVgpgjiU3MBCd6v00GKlAkUwBm4X500=";
   };
   sniprun-bin = rustPlatform.buildRustPackage {
     pname = "sniprun-bin";
     inherit version src;
 
-    cargoHash = "sha256-Ki1IFQzG4rOakGX5HsYWL8GeQ53dN7WAIZ113+bwcvI=";
+    cargoHash = "sha256-6xh4YyXGIqrU9ixQ6QDCGDtaROoPe8iSMlytclbqqtY=";
 
     nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/fix-paths.patch b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/fix-paths.patch
index 003a8014b598..71df88215109 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/fix-paths.patch
+++ b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/fix-paths.patch
@@ -1,13 +1,12 @@
 diff --git a/lua/sniprun.lua b/lua/sniprun.lua
-index 49be442..9342351 100644
+index 2c5d460..f785caa 100644
 --- a/lua/sniprun.lua
 +++ b/lua/sniprun.lua
-@@ -3,9 +3,7 @@ M.ping_anwsered = 0
+@@ -3,8 +3,7 @@ M.ping_anwsered = 0
  M.info_floatwin = {}
  
  -- See https://github.com/tjdevries/rofl.nvim/blob/632c10f2ec7c56882a3f7eda8849904bcac6e8af/lua/rofl.lua
--local binary_path = vim.fn.fnamemodify(
--        vim.api.nvim_get_runtime_file("lua/sniprun.lua", false)[1], ":h:h")
+-local binary_path = vim.fn.fnamemodify(vim.api.nvim_get_runtime_file("lua/sniprun.lua", false)[1], ":h:h")
 -    .. "/target/release/sniprun"
 +local binary_path = "@sniprun@"
  
