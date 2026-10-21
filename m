From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.jujutsu: fix build
Date: Wed, 21 Oct 2026 22:08:14 +0000
Message-ID: <577054.patch.c0471b0ad165@nixpkgs.nixlore.dev>
In-Reply-To: <577054@nixpkgs.nixlore.dev>
References: <577054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577054/commits/c0471b0ad16583e738ec09c62e9606197281b50d
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/ju/jujutsu/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 0659c767d2ee..e234ba8d5370 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -10,8 +10,6 @@
   buildPackages,
   nix-update-script,
   versionCheckHook,
-  mkdocs,
-  python3,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -33,9 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-    mkdocs
+    buildPackages.mkdocs
   ]
-  ++ (with python3.pkgs; [
+  # Via buildPackages: nested python3.pkgs.* access is not spliced, so these
+  # would otherwise be built for the host platform, breaking pkgsStatic.
+  ++ (with buildPackages.python3.pkgs; [
     mdx-breakless-lists
     mdx-truly-sane-lists
     mike
