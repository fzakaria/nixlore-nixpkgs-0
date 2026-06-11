From: "vmfunc" <celeste@collar.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sif: stamp version and install man page
Date: Thu, 11 Jun 2026 02:41:31 +0000
Message-ID: <530572.patch.6f8e3f422e20@nixpkgs.nixlore.dev>
In-Reply-To: <530572@nixpkgs.nixlore.dev>
References: <530572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530572/commits/6f8e3f422e207bc94569e6a2bb097e9153ca7f20
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested in review of #530117: set the version via ldflags (upstream
uses lowercase main.version) and install the sif.1 man page.
---
 pkgs/by-name/si/sif/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
index 5894dd26141f..0b33852a7892 100644
--- a/pkgs/by-name/si/sif/package.nix
+++ b/pkgs/by-name/si/sif/package.nix
@@ -2,10 +2,11 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
   nix-update-script,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "sif";
   version = "0-unstable-2026-06-11";
 
@@ -20,16 +21,24 @@ buildGoModule {
 
   subPackages = [ "cmd/sif" ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   env.CGO_ENABLED = 0;
 
   ldflags = [
     "-s"
     "-w"
+    # upstream stamps the lowercase main.version, see cmd/sif/main.go
+    "-X main.version=${finalAttrs.version}"
   ];
 
   # network-dependent tests
   doCheck = false;
 
+  postInstall = ''
+    installManPage man/sif.1
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version=branch"
@@ -44,4 +53,4 @@ buildGoModule {
     maintainers = with lib.maintainers; [ vmfunc ];
     mainProgram = "sif";
   };
-}
+})
