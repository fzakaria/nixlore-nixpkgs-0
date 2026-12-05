From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rage: 0.12.1 -> 0.13.0
Date: Sat, 05 Dec 2026 14:35:17 +0000
Message-ID: <597950.patch.76493ddbb250@nixpkgs.nixlore.dev>
In-Reply-To: <597950@nixpkgs.nixlore.dev>
References: <597950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597950/commits/76493ddbb250ad29537636dd66338766df273b4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit d3271ad079ed8c0982bcbe134ddb8a7b9e9d52e8)
---
 pkgs/by-name/ra/rage/package.nix | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
index 6808cd5305ad..49363aaa884f 100644
--- a/pkgs/by-name/ra/rage/package.nix
+++ b/pkgs/by-name/ra/rage/package.nix
@@ -1,37 +1,46 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch,
   installShellFiles,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rage";
-  version = "0.12.1";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "str4d";
     repo = "rage";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZOY0cr0uO5ls3tj80PZqzbdjhcw9jKRJvHC60JaBOm0=";
+    hash = "sha256-WoMvIuZpDbkr8UWR09fIz0WPQAZxwHK2JxEd2OCCUqQ=";
   };
 
-  cargoHash = "sha256-0PfePGkMOSbHemc8gWnQR7W4/R5EMuXBKaFntL6dSPI=";
+  patches = [
+    (fetchpatch {
+      name = "skip-rage-mount-cli-tests.patch";
+      url = "https://github.com/str4d/rage/commit/1b4c399d32fa66f1b93edd5e89aa698fc23d675d.patch";
+      hash = "sha256-gvZSlNcttbvON47gDuIvjS68hpUd7S70xe2yfipuLCc=";
+    })
+  ];
+
+  cargoHash = "sha256-4jnK6WcnDvIY0E4ttyQlbztR0b1WLqfgnJck7pOMAPc=";
 
   nativeBuildInputs = [
     installShellFiles
   ];
 
-  # cargo test has an x86-only dependency
-  doCheck = stdenv.hostPlatform.isx86;
+  preBuild = ''
+    export RAGE_ASSETS_DIR="$PWD/assets"
+  '';
 
   postInstall = ''
-    installManPage target/*/release/manpages/man1/*
+    installManPage assets/manpages/man1/*
     installShellCompletion \
-      --bash target/*/release/completions/*.bash \
-      --fish target/*/release/completions/*.fish \
-      --zsh target/*/release/completions/_*
+      --bash assets/completions/*.bash \
+      --fish assets/completions/*.fish \
+      --zsh assets/completions/_rage assets/completions/_rage-keygen
   '';
 
   meta = {
