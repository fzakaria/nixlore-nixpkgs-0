From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3sup: modernize
Date: Sun, 23 Aug 2026 07:11:28 +0000
Message-ID: <555654.patch.76253f836f25@nixpkgs.nixlore.dev>
In-Reply-To: <555654@nixpkgs.nixlore.dev>
References: <555654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555654/commits/76253f836f250194fc38295e3ecba72cdfe3e446
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/k3/k3sup/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/k3/k3sup/package.nix b/pkgs/by-name/k3/k3sup/package.nix
index 24308df4c589..712983cc5460 100644
--- a/pkgs/by-name/k3/k3sup/package.nix
+++ b/pkgs/by-name/k3/k3sup/package.nix
@@ -6,17 +6,20 @@
   installShellFiles,
   bash,
   openssh,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "k3sup";
   version = "0.13.13";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "alexellis";
     repo = "k3sup";
-    rev = finalAttrs.version;
-    sha256 = "sha256-6S8PMIRITXbS5fFexCBEekVDZwTvZ4bN9sanjiDY39M=";
+    tag = finalAttrs.version;
+    hash = "sha256-6S8PMIRITXbS5fFexCBEekVDZwTvZ4bN9sanjiDY39M=";
   };
 
   nativeBuildInputs = [
@@ -35,7 +38,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X github.com/alexellis/k3sup/cmd.GitCommit=ref/tags/${finalAttrs.version}"
     "-X github.com/alexellis/k3sup/cmd.Version=${finalAttrs.version}"
   ];
@@ -50,6 +52,10 @@ buildGoModule (finalAttrs: {
       --fish <($out/bin/k3sup completion fish)
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/alexellis/k3sup";
     description = "Bootstrap Kubernetes with k3s over SSH";
