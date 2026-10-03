From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inventree: add nixos test to passthru.tests
Date: Sat, 03 Oct 2026 19:21:43 +0000
Message-ID: <569934.patch.342aca4bc9db@nixpkgs.nixlore.dev>
In-Reply-To: <569934@nixpkgs.nixlore.dev>
References: <569934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569934/commits/342aca4bc9dbd167a18d49dfff7971f96331921e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inventree/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index fc63844cbdf9..bb9189d8fcd4 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -11,6 +11,7 @@
   yarnBuildHook,
   yarnConfigHook,
   yarnInstallHook,
+  nixosTests,
 }:
 let
 
@@ -306,6 +307,7 @@ python3Packages.buildPythonApplication rec {
     in
     {
       inherit frontend pythonPath;
+      tests.nixos = nixosTests.inventree;
     };
 
   meta = {
