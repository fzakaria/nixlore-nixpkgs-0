From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sequoia-sqop: 0.35.0 -> 0.37.3
Date: Thu, 22 Jan 2026 00:54:22 +0000
Message-ID: <482495.patch.c328f60e1533@nixpkgs.nixlore.dev>
In-Reply-To: <482495@nixpkgs.nixlore.dev>
References: <482495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482495/commits/c328f60e1533ea21b6cd025b8d20e7c127103a58
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/sequoia-pgp/sequoia-sop/-/blob/v0.37.3/NEWS
---
 pkgs/by-name/se/sequoia-sqop/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sqop/package.nix b/pkgs/by-name/se/sequoia-sqop/package.nix
index a8525c42305c..c8f7be74f609 100644
--- a/pkgs/by-name/se/sequoia-sqop/package.nix
+++ b/pkgs/by-name/se/sequoia-sqop/package.nix
@@ -5,12 +5,13 @@
   nix-update-script,
   installShellFiles,
   rustPlatform,
+  sqlite,
   pkg-config,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "sequoia-sqop";
-  version = "0.35.0";
+  version = "0.37.3";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
@@ -18,10 +19,10 @@ rustPlatform.buildRustPackage rec {
     # generated etc
     repo = "sequoia-sop";
     rev = "v${version}";
-    hash = "sha256-JgLozj9LZwk6TRHj2d4kiq8j3aILBUWaE9ldzvlTBNs=";
+    hash = "sha256-7fyItwtzNia97fbLJ1YkpkS7KmCo3I81uksh3lNvxwU=";
   };
 
-  cargoHash = "sha256-Cg07SlNmG6ELZmoQfkr6ADrGJirbFm0D1Iko1WVNfl0=";
+  cargoHash = "sha256-NrJYFf2bK/QwfFpIrPD8Zc9N/tKVbN2I48jA2B0rNWk=";
 
   nativeBuildInputs = [
     pkg-config
@@ -31,17 +32,20 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     nettle
+    sqlite
   ];
+
   buildFeatures = [ "cli" ];
 
+  env.ASSET_OUT_DIR = "/tmp/";
+
   # Install manual pages
   postInstall = ''
-    mkdir -p $out/share/man
-    cp -r man-sqop $out/share/man/man1
+    installManPage /tmp/man-pages/*.*
     installShellCompletion --cmd sqop \
-      --bash target/*/release/build/sequoia-sop*/out/sqop.bash \
-      --fish target/*/release/build/sequoia-sop*/out/sqop.fish \
-      --zsh target/*/release/build/sequoia-sop*/out/_sqop
+      --bash /tmp/shell-completions/sqop.bash \
+      --fish /tmp/shell-completions/sqop.fish \
+      --zsh /tmp/shell-completions/_sqop
     # Also elv and powershell are generated there
   '';
 
