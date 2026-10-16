From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {mirth,vimPlugins.mirth}: move to getting Vim stuffs from the $src
Date: Fri, 16 Oct 2026 05:11:41 +0000
Message-ID: <574704.patch.d54b615a5862@nixpkgs.nixlore.dev>
In-Reply-To: <574704@nixpkgs.nixlore.dev>
References: <574704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574704/commits/d54b615a5862654ffaefdda70c72a1abbb481d02
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output method has 2 big downsides:

1. requires building mirth just to get vim which can be expensive
2. unnecessarily limits the platforms for which the plugin can be
   installed
---
 .../editors/vim/plugins/non-generated/mirth/default.nix   | 8 ++------
 pkgs/by-name/mi/mirth/package.nix                         | 4 +---
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix
index 3409d9f27312..5ae69eec0fa5 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix
@@ -3,13 +3,9 @@
 vimUtils.buildVimPlugin {
   pname = "mirth";
   inherit (mirth) version;
-  src = mirth.vim;
+  src = "${mirth.src}/tools/mirth-vim";
   meta = {
-    inherit (mirth.meta)
-      homepage
-      license
-      platforms
-      ;
+    inherit (mirth.meta) homepage license;
     description = "Syntax highlighting & filetype detection for the Mirth programming language";
   };
 }
diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index d77dae2f08e1..c4052b999f06 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation {
     "bin"
     "doc"
     "examples"
-    "vim"
   ];
 
   strictDeps = true;
@@ -67,12 +66,11 @@ stdenv.mkDerivation {
     runHook preInstall
 
     install -d "$lib/lib/mirth" "$doc/share/doc/mirth/tutorial" \
-      "$examples/share/mirth/examples" "$vim"
+      "$examples/share/mirth/examples"
 
     cp -Tr lib "$lib/lib/mirth"
     cp -Tr examples "$examples/share/mirth/examples"
     cp -Tr tutorial "$doc/share/doc/mirth/tutorial"
-    cp -Tr tools/mirth-vim  "$vim"
 
     bin/mirth2 src/main.mth --docs "$doc/share/doc/mirth" -c
     install -Dm644 LICENSE README.md -t "$doc/share/doc/mirth"
