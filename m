From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] immich: 2.1.0 -> 2.2.1
Date: Sun, 02 Nov 2025 14:01:04 +0000
Message-ID: <457807.patch.1ff7a815cbf7@nixpkgs.nixlore.dev>
In-Reply-To: <457807@nixpkgs.nixlore.dev>
References: <457807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457807/commits/1ff7a815cbf755390d63642db8c3c2e774cd993d
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/v2.1.0...v2.2.1

Changelog: https://github.com/immich-app/immich/releases/tag/v2.2.0
           https://github.com/immich-app/immich/releases/tag/v2.2.1
(cherry picked from commit 738dcf167d04689293fb6c5caa7af84902a3262f)
---
 pkgs/by-name/im/immich-cli/package.nix              | 2 +-
 pkgs/by-name/im/immich-machine-learning/package.nix | 5 +++++
 pkgs/by-name/im/immich/package.nix                  | 6 +++---
 3 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/immich-cli/package.nix b/pkgs/by-name/im/immich-cli/package.nix
index d327a778ea77..57c223e9e794 100644
--- a/pkgs/by-name/im/immich-cli/package.nix
+++ b/pkgs/by-name/im/immich-cli/package.nix
@@ -12,7 +12,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "immich-cli";
-  version = "2.2.97";
+  version = "2.2.99";
   inherit (immich) src pnpmDeps;
 
   postPatch = ''
diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index ce78b6c6c49a..92bf2b833aab 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -22,6 +22,10 @@ python.pkgs.buildPythonApplication rec {
     "pydantic-settings"
   ];
 
+  pythonRemoveDeps = [
+    "setuptools"
+  ];
+
   build-system = with python.pkgs; [
     hatchling
     cython
@@ -45,6 +49,7 @@ python.pkgs.buildPythonApplication rec {
       gunicorn
       huggingface-hub
       tokenizers
+      rapidocr
     ]
     ++ uvicorn.optional-dependencies.standard;
 
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 3f9e023ba85f..6d2750aa1dd5 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -34,7 +34,7 @@
 }:
 let
   pnpm = pnpm_10;
-  version = "2.1.0";
+  version = "2.2.1";
 
   esbuild' = buildPackages.esbuild.override {
     buildGoModule =
@@ -108,14 +108,14 @@ let
     owner = "immich-app";
     repo = "immich";
     tag = "v${version}";
-    hash = "sha256-xbOzTJKutuR5/oRBUyXjZ4FWAmDnWO+nS7dQcNNRHlE=";
+    hash = "sha256-PBhUTDnZtl7Ri9thSAXuazpcmpWEUNn7BXLix+AuaE8=";
   };
 
   pnpmDeps = pnpm.fetchDeps {
     pname = "immich";
     inherit version src;
     fetcherVersion = 2;
-    hash = "sha256-JqI7te2M88CVfvqEOIggGn64Ue0rkrMlC6HvSRW1CU0=";
+    hash = "sha256-igkO0ID0/9uPtFAXL2v5bcFbCpZK2lcYEctWBKtFKdU=";
   };
 
   web = stdenv.mkDerivation {
