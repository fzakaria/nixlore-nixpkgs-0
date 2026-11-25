From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cadvisor: 0.56.2 -> 0.61.1
Date: Wed, 25 Nov 2026 04:10:32 +0000
Message-ID: <592811.patch.e5f0a296b143@nixpkgs.nixlore.dev>
In-Reply-To: <592811@nixpkgs.nixlore.dev>
References: <592811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592811/commits/e5f0a296b143e699a97d878b2bfa1714a99e75ed
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ca/cadvisor/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/cadvisor/package.nix b/pkgs/by-name/ca/cadvisor/package.nix
index 388d3956c055..5547f644de48 100644
--- a/pkgs/by-name/ca/cadvisor/package.nix
+++ b/pkgs/by-name/ca/cadvisor/package.nix
@@ -3,27 +3,29 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "cadvisor";
-  version = "0.56.2";
+  version = "0.61.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "cadvisor";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-UBQvFlO0pb5mDUrrUTaEsuQcKX7qKQrAMub2knUZWGA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4pl6sN/BepCEo59VQ8x0ODBm1oRoWZ4Q1ayORXsFHZ4=";
   };
 
   modRoot = "./cmd";
 
-  vendorHash = "sha256-JJulf+Wj/bf3l8l0rufcyLlfqefriOzhxCfGUru6+lA=";
+  vendorHash = "sha256-ECLpq1vk2EqJo0DcKvCqLI7Bq3k8L8ji+wuC9It6jGw=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/google/cadvisor/version.Version=${finalAttrs.version}"
+    "-X github.com/google/cadvisor/lib/version.Version=${finalAttrs.version}"
   ];
 
   postInstall = ''
@@ -31,10 +33,22 @@ buildGoModule (finalAttrs: {
     rm $out/bin/example
   '';
 
-  passthru.tests = { inherit (nixosTests) cadvisor; };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    tests = { inherit (nixosTests) cadvisor; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "v(\\d+\\.\\d+\\.\\d+)"
+      ];
+    };
+  };
 
   meta = {
     description = "Analyzes resource usage and performance characteristics of running docker containers";
+    changelog = "https://github.com/google/cadvisor/releases/tag/v${finalAttrs.version}";
     mainProgram = "cadvisor";
     homepage = "https://github.com/google/cadvisor";
     license = lib.licenses.asl20;
