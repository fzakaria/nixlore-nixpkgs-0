From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rush-parallel: 0.11.0 -> 0.11.1
Date: Sun, 08 Nov 2026 08:56:44 +0000
Message-ID: <584871.patch.e3b5cfc986fb@nixpkgs.nixlore.dev>
In-Reply-To: <584871@nixpkgs.nixlore.dev>
References: <584871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584871/commits/e3b5cfc986fb6cad158d84f0f4303b73576cbd46
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ru/rush-parallel/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ru/rush-parallel/package.nix b/pkgs/by-name/ru/rush-parallel/package.nix
index 87478c7c56d7..966a932948bf 100644
--- a/pkgs/by-name/ru/rush-parallel/package.nix
+++ b/pkgs/by-name/ru/rush-parallel/package.nix
@@ -2,32 +2,45 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "rush-parallel";
-  version = "0.11.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "shenwei356";
     repo = "rush";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-T0uR/RPz/E8JlBnW5hTCSK/fRWC8YSptxt0rzaS/Dfo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B17eFbVpTx9aaSadtnLTzHHbQwSf/6glsm5mfYwiuso=";
   };
 
-  vendorHash = "sha256-EnVmzHxalg6CnmNyLFklS5eYE+Yo4fQnmkyLECcuZqQ=";
+  vendorHash = "sha256-+WykyqJQ5S23GHxvUDZbymrews17Ol9t+Wl6Lq2qVUw=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
+  checkFlags =
+    let
+      skippedTests = [
+        # inspects /proc/<pid>/exe of a long-named executable, which fails in the build sandbox
+        "TestLinuxLongExecutableExclusions"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Cross-platform command-line tool for executing jobs in parallel";
     homepage = "https://github.com/shenwei356/rush";
     changelog = "https://github.com/shenwei356/rush/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
-    mainProgram = "rush-parallel";
+    mainProgram = "rush";
   };
 })
