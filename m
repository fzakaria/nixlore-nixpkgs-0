From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zellijPlugins.vim-zellij-navigator: fix build on darwin
Date: Fri, 21 Aug 2026 19:26:41 +0000
Message-ID: <555173.patch.bc156c59cf40@nixpkgs.nixlore.dev>
In-Reply-To: <555173@nixpkgs.nixlore.dev>
References: <555173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555173/commits/bc156c59cf40f374fb7347bea93870eb7ae79ec2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/vim-zellij-navigator.nix       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/vim-zellij-navigator.nix b/pkgs/by-name/ze/zellij/plugins/rust/vim-zellij-navigator.nix
index 6697d1138d8e..103a799a3510 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/vim-zellij-navigator.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/vim-zellij-navigator.nix
@@ -2,6 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  libiconv,
+  pkgsBuildBuild,
+  stdenv,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vim-zellij-navigator";
@@ -16,6 +19,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-AbfgDhQEbm5qULw2HHxG5EMCYdML4VhHxJaAqP2g3u0=";
 
+  depsBuildBuild = lib.optionals stdenv.buildPlatform.isDarwin [
+    pkgsBuildBuild.stdenv.cc
+    libiconv
+  ];
+
   meta = {
     description = "Seamless navigation between Zellij panes and Vim splits";
     homepage = "https://github.com/hiasr/vim-zellij-navigator";
