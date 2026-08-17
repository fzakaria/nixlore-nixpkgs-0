From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bomber-go: 0.4.7 -> 0.5.1
Date: Mon, 17 Aug 2026 22:46:40 +0000
Message-ID: <553740.patch.59a7b9df661a@nixpkgs.nixlore.dev>
In-Reply-To: <553740@nixpkgs.nixlore.dev>
References: <553740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553740/commits/59a7b9df661a5bceb117ffa6351515536aaf4150
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/devops-kung-fu/bomber/releases/tag/v0.5.1
---
 pkgs/by-name/bo/bomber-go/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bo/bomber-go/package.nix b/pkgs/by-name/bo/bomber-go/package.nix
index 9d970d959980..105cd66266e9 100644
--- a/pkgs/by-name/bo/bomber-go/package.nix
+++ b/pkgs/by-name/bo/bomber-go/package.nix
@@ -2,36 +2,39 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "bomber-go";
-  version = "0.4.7";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "devops-kung-fu";
     repo = "bomber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q3x3duXc2++BvVul2a5fBTcPHWrOHpPOGHBUXL08syg=";
+    hash = "sha256-D3xs8lVhrRKVVQYzHN7CQNw5NTC+AxgsWvJxnV0lwGY=";
   };
 
-  vendorHash = "sha256-jVdrvc48/Vt240EYk5PtZCjNGipX7M1qF8OJdpu/qI4=";
+  vendorHash = "sha256-mhGnuNuvMvX4WsqnS7QkWcrPfWEyaQsSKDUOpg9YrO8=";
 
-  ldflags = [
-    "-w"
-    "-s"
-  ];
+  ldflags = [ "-s" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   checkFlags = [
-    "-skip=TestEnrich" # Requires network access
+    # Requires network access
+    "-skip=TestEnrich|TestScanner_enrichVulnerabilities"
   ];
 
+  doInstallCheck = true;
+
   meta = {
     description = "Tool to scans Software Bill of Materials (SBOMs) for vulnerabilities";
     homepage = "https://github.com/devops-kung-fu/bomber";
-    changelog = "https://github.com/devops-kung-fu/bomber/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/devops-kung-fu/bomber/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.mpl20;
-    mainProgram = "bomber";
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "bomber";
   };
 })
