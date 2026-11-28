From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glooctl: 1.22.0 -> 1.22.10
Date: Sat, 28 Nov 2026 02:59:22 +0000
Message-ID: <594439.patch.f7c115fab8a0@nixpkgs.nixlore.dev>
In-Reply-To: <594439@nixpkgs.nixlore.dev>
References: <594439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594439/commits/f7c115fab8a0f0cfed890a0005f75040e1c77c21
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/gl/glooctl/package.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gl/glooctl/package.nix b/pkgs/by-name/gl/glooctl/package.nix
index d7e867fb15c6..b70ef673d650 100644
--- a/pkgs/by-name/gl/glooctl/package.nix
+++ b/pkgs/by-name/gl/glooctl/package.nix
@@ -5,20 +5,22 @@
   fetchFromGitHub,
   installShellFiles,
   writableTmpDirAsHomeHook,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "glooctl";
-  version = "1.22.0";
+  version = "1.22.10";
 
   src = fetchFromGitHub {
     owner = "solo-io";
     repo = "gloo";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-E7azbBC5PkvM1YBJ/O3XsbimHjhoeDQwk1s7v571nOc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4Ew6pVsGzzf6jdDNVsw+kLZS61YPasZJeoDvT8eIB74=";
   };
 
-  vendorHash = "sha256-8BB1Z4TYc+PV5zIVzJTTH3MAtV0KqpcXXl4MdbBqDrc=";
+  vendorHash = "sha256-VNq6iADn/RXzSkc8rc5wWiThHhKT5zyGVmyS5NVBRLc=";
 
   subPackages = [ "projects/gloo/cli/cmd" ];
 
@@ -40,6 +42,21 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/glooctl completion zsh)
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v(1\\.[0-9]+\\.[0-9]+)"
+    ];
+  };
+
   meta = {
     description = "Unified CLI for Gloo, the feature-rich, Kubernetes-native, next-generation API gateway built on Envoy";
     mainProgram = "glooctl";
