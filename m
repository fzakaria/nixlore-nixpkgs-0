From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] podman-tui: modernize
Date: Sun, 06 Sep 2026 19:06:54 +0000
Message-ID: <560649.patch.101ed991b357@nixpkgs.nixlore.dev>
In-Reply-To: <560649@nixpkgs.nixlore.dev>
References: <560649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560649/commits/101ed991b3578fcad9181454f3a8fb4a6c8fb28d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace testers.testVersion with versionCheckHook
- enable __structuredAttrs
- drop redundant -w ldflag (implied by -s)
- add meta.changelog

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/podman-tui/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
index 36d438c199ff..a38cc3bb0886 100644
--- a/pkgs/by-name/po/podman-tui/package.nix
+++ b/pkgs/by-name/po/podman-tui/package.nix
@@ -3,13 +3,15 @@
   stdenv,
   fetchFromGitHub,
   buildGoModule,
-  testers,
   nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "podman-tui";
   version = "2.0.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "containers";
@@ -28,10 +30,7 @@ buildGoModule (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin "darwin";
 
-  ldflags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   checkFlags =
     let
@@ -43,16 +42,21 @@ buildGoModule (finalAttrs: {
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-    command = "HOME=$(mktemp -d) podman-tui version";
-    version = "v${finalAttrs.version}";
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "version";
+
+  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/containers/podman-tui";
+    changelog = "https://github.com/containers/podman-tui/releases/tag/${finalAttrs.src.tag}";
     description = "Podman Terminal UI";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aaronjheng ];
