From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-markdown-composer: 0-unstable-2022-06-14 -> 0-unstable-2025-10-23
Date: Fri, 25 Sep 2026 13:06:01 +0000
Message-ID: <566841.patch.22e3c0fd0bc8@nixpkgs.nixlore.dev>
In-Reply-To: <566841@nixpkgs.nixlore.dev>
References: <566841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566841/commits/22e3c0fd0bc85c83ca23fc3fa59a64e7a65747e5
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim-markdown-composer/default.nix             | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
index cb3b57d80379..72a28cfb4ee6 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
@@ -1,24 +1,24 @@
 {
+  lib,
   fetchFromGitHub,
   nix-update-script,
   rustPlatform,
   vimUtils,
 }:
 let
-  version = "0-unstable-2022-06-14";
+  version = "0-unstable-2025-10-23";
   src = fetchFromGitHub {
     owner = "euclio";
     repo = "vim-markdown-composer";
-    rev = "e6f99bc20cfcb277c63041b1f766e6d5940bcc76";
-    sha256 = "0ljv8cvca8nk91g67mnzip81say04b1wbj9bzcgzy8m6qkz1r2h3";
-    fetchSubmodules = true;
+    rev = "4f53f1c6e41c8fb916c50b50e18284d923f0f3cd";
+    sha256 = "sha256-QODj8J2d2Qo8/B0rv5HthSidZcBgY11oNKwT8jCO6kI=";
   };
 
   vim-markdown-composer-bin = rustPlatform.buildRustPackage {
     pname = "vim-markdown-composer-bin";
     inherit src version;
 
-    cargoHash = "sha256-xzlEIaDEYDbxJ6YqzF+lSHcB9O+brClw026YI1YeNUc=";
+    cargoHash = "sha256-/wkXbd4cEOEVhWW5KzMavay7a4XI1deonjn0QCP6z7I=";
     # tests require network access
     doCheck = false;
   };
@@ -45,8 +45,9 @@ vimUtils.buildVimPlugin {
   };
 
   meta = {
+    description = "(Neo)vim plugin for asynchronous Markdown previews";
     homepage = "https://github.com/euclio/vim-markdown-composer/";
-    # rust build error
-    broken = true;
+    # https://github.com/euclio/vim-markdown-composer/blob/4f53f1c6e41c8fb916c50b50e18284d923f0f3cd/doc/markdown-composer.txt#L4
+    license = lib.licenses.mit;
   };
 }
