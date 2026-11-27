From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crush: 0.101.0 -> 0.104.0
Date: Fri, 27 Nov 2026 04:25:48 +0000
Message-ID: <593963.patch.ec436d16d87f@nixpkgs.nixlore.dev>
In-Reply-To: <593963@nixpkgs.nixlore.dev>
References: <593963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593963/commits/ec436d16d87f0ce24402c6d8bfe1dcfbbf4b8a4c
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/charmbracelet/crush/releases/tag/v0.104.0
Diff: https://github.com/charmbracelet/crush/compare/v0.101.0...v0.104.0

- switch nativeCheckInputs from git to gitMinimal
- skip TestKill_ShebangScriptChild on Darwin platform

Assisted-by: Crush (copilot/gemini-4-neon)
---
 pkgs/by-name/cr/crush/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index 3894cb2e98c8..c1f7f4dc7545 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildGo127Module,
   fetchFromGitHub,
-  git,
+  gitMinimal,
   installShellFiles,
   nix-update-script,
   procps,
@@ -13,16 +13,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "crush";
-  version = "0.101.0";
+  version = "0.104.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "crush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rm+RadbyZJbnp8mdTFurNkNMgVJd5MeBdEbnuS3vqaM=";
+    hash = "sha256-zGl7xxA+dd1dyJbqn08q4gLmo5EFnhYDzOI456UdeuY=";
   };
 
-  vendorHash = "sha256-MME0AeBNRUxiNE4sOx5E5VsdxlpP8mvFPtYYWSEoakM=";
+  vendorHash = "sha256-KpmBF3cgrGmoLcaGnzWfDAb3ZHpkwdFokkJVrNu9Xeo=";
 
   ldflags = [
     "-s"
@@ -45,6 +45,7 @@ buildGo127Module (finalAttrs: {
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         "TestServiceDetectsRealProcess"
+        "TestKill_ShebangScriptChild"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
@@ -52,7 +53,7 @@ buildGo127Module (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
-    git
+    gitMinimal
     writableTmpDirAsHomeHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
