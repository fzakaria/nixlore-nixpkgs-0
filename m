From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] shelfmark{,-frontend}: 1.2.1 -> 1.2.2
Date: Fri, 01 May 2026 14:10:46 +0000
Message-ID: <515487.patch.088daa4b922b@nixpkgs.nixlore.dev>
In-Reply-To: <515487@nixpkgs.nixlore.dev>
References: <515487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515487/commits/088daa4b922b17640900d7d32c2030e61b8699a4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/calibrain/shelfmark/compare/v1.2.1...v1.2.2

Changelog: https://github.com/calibrain/shelfmark/releases/tag/v1.2.2
---
 pkgs/by-name/sh/shelfmark-frontend/package.nix | 2 +-
 pkgs/by-name/sh/shelfmark/package.nix          | 8 +++++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shelfmark-frontend/package.nix b/pkgs/by-name/sh/shelfmark-frontend/package.nix
index 95fcfeac6214..c39f7920f828 100644
--- a/pkgs/by-name/sh/shelfmark-frontend/package.nix
+++ b/pkgs/by-name/sh/shelfmark-frontend/package.nix
@@ -9,7 +9,7 @@ buildNpmPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
-  npmDepsHash = "sha256-VCnxEcaqWo31oIpF6X8Lid4I/aaQCQZ9l9rV6TTqXPI=";
+  npmDepsHash = "sha256-c/KDGUe+X4dfzbDXpkzYsEzvBxJjq46PTzqbgoCdGgw=";
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index ca13ad35ae59..2267d26bda21 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  python3Packages,
+  python314Packages,
   makeWrapper,
   nixosTests,
   shelfmark-frontend,
@@ -10,6 +10,8 @@
 }:
 
 let
+  python3Packages = python314Packages;
+
   pythonDeps = with python3Packages; [
     flask
     flask-cors
@@ -35,13 +37,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shelfmark";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "calibrain";
     repo = "shelfmark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fe7zu51gFG2QgcBWcGkFi64CdZW4ohZg+7jdmeMFVLI=";
+    hash = "sha256-4x5HwVNNGmoJ/ey1+hc7IqgYjaEJjOWpFuqGlTc4MsM=";
   };
 
   nativeBuildInputs = [
