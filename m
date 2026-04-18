From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emmylua_{check,doc_cli}: use version and src from emmylua-ls
Date: Sat, 18 Apr 2026 13:50:31 +0000
Message-ID: <511154.patch.d9e0579ece0d@nixpkgs.nixlore.dev>
In-Reply-To: <511154@nixpkgs.nixlore.dev>
References: <511154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511154/commits/d9e0579ece0d149131e2c28a7cc061f8a3c1d1b2
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

think this should be better for r-ryantm so all packages get updated at the same time
---
 pkgs/by-name/em/emmylua-check/package.nix   | 11 ++---------
 pkgs/by-name/em/emmylua-doc-cli/package.nix | 11 ++---------
 2 files changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/em/emmylua-check/package.nix b/pkgs/by-name/em/emmylua-check/package.nix
index 1593e92677c2..073f1a20b1c9 100644
--- a/pkgs/by-name/em/emmylua-check/package.nix
+++ b/pkgs/by-name/em/emmylua-check/package.nix
@@ -1,22 +1,15 @@
 {
   lib,
   openssl,
+  emmylua-ls,
   pkg-config,
-  fetchFromGitHub,
   rustPlatform,
   versionCheckHook,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "emmylua_check";
-  version = "0.22.0";
-
-  src = fetchFromGitHub {
-    owner = "EmmyLuaLs";
-    repo = "emmylua-analyzer-rust";
-    tag = finalAttrs.version;
-    hash = "sha256-Zj5nLeTH/4sVElYP+erg6bSTX8jFqF7sqiXfaMam8pE=";
-  };
+  inherit (emmylua-ls) version src;
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/by-name/em/emmylua-doc-cli/package.nix b/pkgs/by-name/em/emmylua-doc-cli/package.nix
index bf04b27f2c26..ee9f3f210f3e 100644
--- a/pkgs/by-name/em/emmylua-doc-cli/package.nix
+++ b/pkgs/by-name/em/emmylua-doc-cli/package.nix
@@ -1,19 +1,12 @@
 {
-  fetchFromGitHub,
   lib,
+  emmylua-ls,
   rustPlatform,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "emmylua_doc_cli";
-  version = "0.22.0";
-
-  src = fetchFromGitHub {
-    owner = "EmmyLuaLs";
-    repo = "emmylua-analyzer-rust";
-    tag = finalAttrs.version;
-    hash = "sha256-Zj5nLeTH/4sVElYP+erg6bSTX8jFqF7sqiXfaMam8pE=";
-  };
+  inherit (emmylua-ls) version src;
 
   buildAndTestSubdir = "crates/emmylua_doc_cli";
 
