From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-gone: 1.2.5 -> 1.3.1
Date: Sat, 11 Oct 2025 08:51:35 +0000
Message-ID: <450937.patch.c985b93fe200@nixpkgs.nixlore.dev>
In-Reply-To: <450937@nixpkgs.nixlore.dev>
References: <450937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450937/commits/c985b93fe200aaffd5e537f9209d2233832a4126
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/gi/git-gone/package.nix | 27 +++------------------------
 1 file changed, 3 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/gi/git-gone/package.nix b/pkgs/by-name/gi/git-gone/package.nix
index 7c79ea3a1d1e..e2ad77b74e84 100644
--- a/pkgs/by-name/gi/git-gone/package.nix
+++ b/pkgs/by-name/gi/git-gone/package.nix
@@ -2,41 +2,20 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  installShellFiles,
-  asciidoctor,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "git-gone";
-  version = "1.2.5";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "swsnr";
     repo = "git-gone";
     tag = "v${version}";
-    hash = "sha256-4BhFombZCmv/GNG2OcNlWNKTk2h65yKn1ku734gCBCQ=";
+    hash = "sha256-/8ujbZ7FQTZzTG4HnHg6v3rWhxt2PuSGwIJpBVTxhfM=";
   };
 
-  # remove if updating to rust 1.85
-  postPatch = ''
-    substituteInPlace Cargo.toml \
-      --replace-fail "[package]" ''$'cargo-features = ["edition2024"]\n[package]'
-  '';
-
-  cargoHash = "sha256-VjnnrVN+uST99paImI1uNj34CNozid7ZiPslJqvmKCs=";
-
-  # remove if updating to rust 1.85
-  env.RUSTC_BOOTSTRAP = 1;
-
-  nativeBuildInputs = [
-    installShellFiles
-    asciidoctor
-  ];
-
-  postInstall = ''
-    asciidoctor --backend=manpage git-gone.1.adoc -o git-gone.1
-    installManPage git-gone.1
-  '';
+  cargoHash = "sha256-93nZhZOtti28FetuOYtvh6LOtQJV+cEHbOkrJ+3m1m4=";
 
   meta = {
     description = "Cleanup stale Git branches of merge requests";
