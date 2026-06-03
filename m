From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterjs-server: 0.7.1 -> 0.8.0
Date: Wed, 03 Jun 2026 11:53:22 +0000
Message-ID: <527526.patch.3e64e2f96fdb@nixpkgs.nixlore.dev>
In-Reply-To: <527526@nixpkgs.nixlore.dev>
References: <527526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527526/commits/3e64e2f96fdbbfa6f5904be50215ee577495d767
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-4-8
---
 pkgs/by-name/ma/matterjs-server/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matterjs-server/package.nix b/pkgs/by-name/ma/matterjs-server/package.nix
index 4195dcefbf00..45afc8f9c4cc 100644
--- a/pkgs/by-name/ma/matterjs-server/package.nix
+++ b/pkgs/by-name/ma/matterjs-server/package.nix
@@ -12,7 +12,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "matterjs-server";
-  version = "0.7.1";
+  version = "0.8.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -20,10 +20,10 @@ buildNpmPackage (finalAttrs: {
     owner = "matter-js";
     repo = "matterjs-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iWFhpPeqY3RVfIrZa+Y2KmwWIZtMtj8EjwjoWYaA/Ao=";
+    hash = "sha256-AjCfPovhYKUeU4Xrsh6uL0pPG+ja0n+efFTbwre83m4=";
   };
 
-  npmDepsHash = "sha256-ZjznhmsLavnLsNHNzH9IlZdLRMYpbLKz1q2O9A/ut+Y=";
+  npmDepsHash = "sha256-1q8eRCLrYJDdD4Tku3NVCvXHSY+bmyw8vZk95WvsYOI=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -32,6 +32,8 @@ buildNpmPackage (finalAttrs: {
 
   buildInputs = [ udev ];
 
+  env.CXXFLAGS = "-std=c++20";
+
   preBuild = "npm run version -- --apply";
 
   dontNpmInstall = true;
