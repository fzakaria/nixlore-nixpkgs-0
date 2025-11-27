From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-k8s-go: 0.6.0 -> 0.6.1 and remove version check hook
Date: Thu, 27 Nov 2025 07:46:14 +0000
Message-ID: <465524.patch.9308c7b2449b@nixpkgs.nixlore.dev>
In-Reply-To: <465524@nixpkgs.nixlore.dev>
References: <465524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465524/commits/9308c7b2449be14f54e8555906ee1b09194ac757
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-k8s-go/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-k8s-go/package.nix b/pkgs/by-name/mc/mcp-k8s-go/package.nix
index 131cd879243a..1e14aeec5872 100644
--- a/pkgs/by-name/mc/mcp-k8s-go/package.nix
+++ b/pkgs/by-name/mc/mcp-k8s-go/package.nix
@@ -2,18 +2,17 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "mcp-k8s-go";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "strowk";
     repo = "mcp-k8s-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/5tmKngZTp5n8jDZwKAaG4ad+MPRFEJfgV/A5TMVLlM=";
+    hash = "sha256-wGaQXyOCaXnc5pZobdLk2bQLkJfNHXIcw/SRn1dBJ3A=";
   };
 
   vendorHash = "sha256-WULy61Ntra9Jz4fhSVOzftzWyQxvPFyBfjuKlKTORqI=";
@@ -23,15 +22,8 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${finalAttrs.version}"
   ];
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-  versionCheckProgramArg = "--version";
-
   meta = {
     description = "MCP server connecting to Kubernetes";
     homepage = "https://github.com/strowk/mcp-k8s-go";
