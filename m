From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-statuses: 0.8.2 -> 1.0.0
Date: Tue, 03 Nov 2026 17:34:27 +0000
Message-ID: <582758.patch.fa85ae612fb1@nixpkgs.nixlore.dev>
In-Reply-To: <582758@nixpkgs.nixlore.dev>
References: <582758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582758/commits/fa85ae612fb1de0d062ff1b2ae4b7fd392c16cc1
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bircni/git-statuses/compare/0.8.2...1.0.0

Changelog: https://github.com/bircni/git-statuses/blob/1.0.0/CHANGELOG.md
---
 pkgs/by-name/gi/git-statuses/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-statuses/package.nix b/pkgs/by-name/gi/git-statuses/package.nix
index 0c57ed4f0393..a94d7885bed5 100644
--- a/pkgs/by-name/gi/git-statuses/package.nix
+++ b/pkgs/by-name/gi/git-statuses/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-statuses";
-  version = "0.8.2";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "bircni";
     repo = "git-statuses";
     tag = finalAttrs.version;
-    hash = "sha256-hZ0/lC7Xjv+CDi2uucRa009nTCrKIrBFj3BbZsciJ2o=";
+    hash = "sha256-2TY5/3+NLCews07fQ5nrmubmICmdKhqFFvvI0VvFlRI=";
   };
 
-  cargoHash = "sha256-RMRATVe6NILxNiNVkcdv5x5BYVL5UUphtrrGRWN18KU=";
+  cargoHash = "sha256-LWeQYsH6xG9RCCp8BROmrK2jP5XcXnyGZPy7rVnvr94=";
 
   # Needed to get openssl-sys to use pkg-config.
   env.OPENSSL_NO_VENDOR = 1;
@@ -34,6 +34,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
   ];
+
+  # tests print tables and check their content,
+  # but in the sandbox, stty has "rows 0; columns 0;"
+  # so a newline is inserted after every char
+  preCheck = ''
+    stty -F /dev/stdout cols 100
+  '';
+
   nativeInstallCheckInputs = [
     git
     versionCheckHook
