From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nelm: 1.30.2 -> 2.2.0
Date: Thu, 12 Nov 2026 12:58:54 +0000
Message-ID: <587186.patch.a190fdcb1383@nixpkgs.nixlore.dev>
In-Reply-To: <587186@nixpkgs.nixlore.dev>
References: <587186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587186/commits/a190fdcb1383197b89096f31a07377a64d22c078
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nelm/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ne/nelm/package.nix b/pkgs/by-name/ne/nelm/package.nix
index 4923b87ef58f..22d7e8acc768 100644
--- a/pkgs/by-name/ne/nelm/package.nix
+++ b/pkgs/by-name/ne/nelm/package.nix
@@ -4,28 +4,32 @@
   fetchFromGitHub,
   installShellFiles,
   lib,
+  nix-update-script,
   stdenv,
   versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "nelm";
-  version = "1.30.2";
+  version = "2.2.0";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "nelm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fvTt2pkjXPO1fsG6bfn6PKP6whNLpWrh2HIGE6aaHX0=";
+    hash = "sha256-GwD/tz7tI0iAwwWRYtFtjASff9agrXPVTlDJ/7cCpfk=";
   };
 
-  vendorHash = "sha256-ddI1TFqz4tVJnExZkxpPSVIU4XUFo7S/sWGdcT0OGAE=";
+  vendorHash = "sha256-QluzTRw+/fcFPpzsqfkQjheWQk0a+cc/LXIZizTqux8=";
 
   subPackages = [ "cmd/nelm" ];
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/werf/nelm/pkg/common.Version=${finalAttrs.version}"
+    "-X github.com/werf/nelm/v2/pkg/common.Brand=Nelm"
+    "-X github.com/werf/nelm/v2/pkg/common.Version=${finalAttrs.version}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -33,10 +37,6 @@ buildGoModule (finalAttrs: {
   # Tests are currently broken upstream because they were neglected after some
   # sort of a refactor. This is not a packaging problem.
   doCheck = false;
-  preCheck = ''
-    # Test all packages.
-    unset subPackages
-  '';
 
   postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
     let
@@ -55,6 +55,8 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgramArg = "version";
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
   meta = {
     description = "Kubernetes deployment tool, alternative to Helm 3";
     longDescription = ''
