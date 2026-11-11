From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.vim-clap: fix build with system libraries
Date: Wed, 11 Nov 2026 14:08:58 +0000
Message-ID: <586736.patch.40c135441977@nixpkgs.nixlore.dev>
In-Reply-To: <586736@nixpkgs.nixlore.dev>
References: <586736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586736/commits/40c135441977b03beb332c56723d5092b1cec5b6
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/vim-clap/default.nix    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
index 4b2580557baf..f0fa376413c5 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
@@ -5,6 +5,8 @@
   fetchpatch2,
   pkg-config,
   libgit2,
+  oniguruma,
+  rust-jemalloc-sys,
   zlib,
   vimUtils,
   nix-update-script,
@@ -52,6 +54,8 @@ let
 
     buildInputs = [
       libgit2
+      oniguruma
+      rust-jemalloc-sys
       zlib
     ];
   };
