From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubeshark: modernize
Date: Sun, 23 Aug 2026 15:42:10 +0000
Message-ID: <555780.patch.02bbf980ba6d@nixpkgs.nixlore.dev>
In-Reply-To: <555780@nixpkgs.nixlore.dev>
References: <555780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555780/commits/02bbf980ba6d8ba0e0ab92e7e61c4e2d92b3b136
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ku/kubeshark/package.nix | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ku/kubeshark/package.nix b/pkgs/by-name/ku/kubeshark/package.nix
index 87e7991a8a64..b804d3933ba8 100644
--- a/pkgs/by-name/ku/kubeshark/package.nix
+++ b/pkgs/by-name/ku/kubeshark/package.nix
@@ -4,8 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  testers,
-  kubeshark,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -13,6 +12,8 @@ buildGoModule (finalAttrs: {
   pname = "kubeshark";
   version = "53.4.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "kubeshark";
     repo = "kubeshark";
@@ -28,7 +29,6 @@ buildGoModule (finalAttrs: {
     in
     [
       "-s"
-      "-w"
       "-X ${t}/misc.GitCommitHash=${finalAttrs.src.tag}"
       "-X ${t}/misc.Branch=master"
       "-X ${t}/misc.BuildTimestamp=0"
@@ -38,11 +38,6 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  checkPhase = ''
-    go test ./...
-  '';
-  doCheck = true;
-
   # Tests bind loopback sockets via httptest.
   __darwinAllowLocalNetworking = true;
 
@@ -53,14 +48,11 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/kubeshark completion zsh)
   '';
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = kubeshark;
-      command = "kubeshark version";
-      inherit (finalAttrs) version;
-    };
-    updateScript = nix-update-script { };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     changelog = "https://github.com/kubeshark/kubeshark/releases/tag/v${finalAttrs.version}";
