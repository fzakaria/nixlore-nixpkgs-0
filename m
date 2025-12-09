From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] argc: add nix-update-script
Date: Tue, 09 Dec 2025 02:31:43 +0000
Message-ID: <469152.patch.13f1defdd939@nixpkgs.nixlore.dev>
In-Reply-To: <469152@nixpkgs.nixlore.dev>
References: <469152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469152/commits/13f1defdd939f1133ee15e6327eba67162c5f3b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78a846953082d8fe4bc80d80fcc016273e8e0a44)
---
 pkgs/by-name/ar/argc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index b354e1230765..87eb027d78b5 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
+  nix-update-script,
 }:
 
 let
@@ -51,6 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--argc-version";
 
   passthru = {
+    update-script = nix-update-script { };
     tests = {
       cross =
         (
