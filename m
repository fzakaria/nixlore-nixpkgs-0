From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.avante-nvim: 0.2.3 -> 0.4.2
Date: Mon, 19 Oct 2026 19:54:51 +0000
Message-ID: <576091.patch.ab7eb8ba4b0b@nixpkgs.nixlore.dev>
In-Reply-To: <576091@nixpkgs.nixlore.dev>
References: <576091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576091/commits/ab7eb8ba4b0b3a72ff2f5e56a584b76a2b9dcef4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/avante-nvim/default.nix     | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
index 7ee0a16efbe4..02d6b7fc9e74 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
@@ -12,18 +12,18 @@
   perl,
 }:
 let
-  version = "0.2.3";
+  version = "0.4.2";
   src = fetchFromGitHub {
     owner = "yetone";
     repo = "avante.nvim";
     tag = "v${version}";
-    hash = "sha256-VJN2ero5ndLqfmMImUF9fqbUKku6Q1CypjK5Q+SB0ck=";
+    hash = "sha256-Xh/Y9dDur5oXJRavAxQIwRNg9/3ofAREkAxmM/0Tyks=";
   };
   avante-nvim-lib = rustPlatform.buildRustPackage {
     pname = "avante-nvim-lib";
     inherit version src;
 
-    cargoHash = "sha256-F0SJ4iv/oL2560KmqH7Sun3F+yXR44daYFbOQRsYlDg=";
+    cargoHash = "sha256-Mtku+MLkDdBYN5xj2x4XbyFXFZ+qTfl1eX2g9VcfpFU=";
 
     nativeBuildInputs = [
       pkg-config
@@ -56,6 +56,8 @@ vimUtils.buildVimPlugin {
   dependencies = with vimPlugins; [
     dressing-nvim
     img-clip-nvim
+    mega-cmdparse
+    mega-logging
     nui-nvim
     nvim-treesitter
     plenary-nvim
