From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.169.0 -> 0.170.0
Date: Sat, 14 Nov 2026 15:55:48 +0000
Message-ID: <588248.patch.f95e098f94ba@nixpkgs.nixlore.dev>
In-Reply-To: <588248@nixpkgs.nixlore.dev>
References: <588248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588248/commits/f95e098f94babfd912249e14ee8502ba0d2b7a05
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gohugoio/hugo/compare/v0.169.0...v0.170.0

Changelog: https://github.com/gohugoio/hugo/releases/tag/v0.170.0
---
 pkgs/by-name/hu/hugo/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 1a0f61c92c92..085a235c0ddb 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "hugo";
-  version = "0.169.0";
+  version = "0.170.0";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7y96YlXPHWJ8MxdJ7L/YWzVNa7D0ahA33Bd8cbdPsVY=";
+    hash = "sha256-jLREJfdGUQkrhYu7UEEpyOy1JYFrHaOXyWf59s40hAA=";
   };
 
-  vendorHash = "sha256-Tjr9P65g4sd/+RklBubYInN7zJm8CJup2pqxABl7sL0=";
+  vendorHash = "sha256-J3XAXt/YprXvAIdZuTzPGwYE3Si/y/uYR67WRF45s7o=";
 
   checkFlags =
     let
@@ -41,10 +41,7 @@ buildGo127Module (finalAttrs: {
 
   proxyVendor = true;
 
-  tags = [
-    "extended"
-    "withdeploy"
-  ];
+  tags = [ "withdeploy" ];
 
   subPackages = [ "." ];
 
@@ -52,7 +49,6 @@ buildGo127Module (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X github.com/gohugoio/hugo/common/hugo.vendorInfo=nixpkgs"
   ];
 
@@ -69,11 +65,8 @@ buildGo127Module (finalAttrs: {
         --zsh  <(${emulator} $out/bin/hugo completion zsh)
     '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
   doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
   passthru.updateScript = nix-update-script { };
