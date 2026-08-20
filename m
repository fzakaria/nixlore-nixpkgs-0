From: "Callum Wong" <mail@callumwong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tea: 0.14.0 -> 0.15.1
Date: Thu, 20 Aug 2026 08:29:16 +0000
Message-ID: <554629.patch.c1d3bb8663c6@nixpkgs.nixlore.dev>
In-Reply-To: <554629@nixpkgs.nixlore.dev>
References: <554629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554629/commits/c1d3bb8663c63929747c44193928f7436bfea942
X-GitHub-Login: wongcallum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module was renamed to gitea.dev/tea and switched to the new gitea.dev/sdk (v1.2.0).
---
 pkgs/by-name/te/tea/package.nix | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
index b965c9b30100..5b3ab74356dd 100644
--- a/pkgs/by-name/te/tea/package.nix
+++ b/pkgs/by-name/te/tea/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitea,
+  gitMinimal,
   installShellFiles,
   stdenv,
   writableTmpDirAsHomeHook,
@@ -9,34 +10,34 @@
 
 buildGoModule (finalAttrs: {
   pname = "tea";
-  version = "0.14.0";
+  version = "0.15.1";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "tea";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-FLaOhU9oDZhpRJnWrXgIV3Cup6L9i5JHP5xWiu9aZkI=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-b0Tzw9feSv/7lp67dzBoNV1l97t/AanUOo910Na6RQo=";
   };
 
-  vendorHash = "sha256-7FLDDJB5ms9miAaxQJ26MCBfRxQZN/RlXyMJweTk7SE=";
+  vendorHash = "sha256-tnA14lDGvEdUnOM1/f4d40PBYY7nXkUOTFzxzvzgJvY=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X code.gitea.io/tea/modules/version.Version=${finalAttrs.version}"
-    "-X code.gitea.io/tea/modules/version.Tags=nixpkgs"
-    "-X code.gitea.io/tea/modules/version.SDK=0.23.2"
-  ];
-
-  checkFlags = [
-    # requires a git repository
-    "-skip=TestRepoFromPath_Worktree"
+    "-X gitea.dev/tea/modules/version.Version=${finalAttrs.version}"
+    "-X gitea.dev/tea/modules/version.Tags=nixpkgs"
+    "-X gitea.dev/tea/modules/version.SDK=1.2.0"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
 
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tea \
@@ -53,6 +54,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Gitea official CLI client";
     homepage = "https://gitea.com/gitea/tea";
+    changelog = "https://gitea.com/gitea/tea/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       j4m3s
