From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter-language-pack: fix build with sys libs
Date: Sat, 07 Nov 2026 06:09:59 +0000
Message-ID: <584300.patch.b99641c49dfa@nixpkgs.nixlore.dev>
In-Reply-To: <584300@nixpkgs.nixlore.dev>
References: <584300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584300/commits/b99641c49dfad862d5cc4c24f2b20adc3c43025a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/tree-sitter-language-pack/default.nix     | 5 +++++
 pkgs/top-level/python-packages.nix                           | 4 +++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
index 20e3c8d6f426..bb87638eba9b 100644
--- a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
@@ -4,11 +4,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchurl,
+  pkg-config,
   python,
   pytestCheckHook,
   rustPlatform,
   stdenv,
   tree-sitter,
+  zstd,
 }:
 
 let
@@ -72,10 +74,13 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [
     buildPackages.zstd
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [ zstd ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   dependencies = [ tree-sitter ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 616db1389297..23c29c37ae99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21359,7 +21359,9 @@ self: super: with self; {
 
   tree-sitter-json = callPackage ../development/python-modules/tree-sitter-json { };
 
-  tree-sitter-language-pack = callPackage ../development/python-modules/tree-sitter-language-pack { };
+  tree-sitter-language-pack = callPackage ../development/python-modules/tree-sitter-language-pack {
+    inherit (pkgs) zstd;
+  };
 
   tree-sitter-languages = callPackage ../development/python-modules/tree-sitter-languages { };
 
