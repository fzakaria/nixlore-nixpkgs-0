From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraform-mcp-server: add version check hook
Date: Mon, 11 Aug 2025 19:56:47 +0000
Message-ID: <432912.patch.3572e6dbcaf5@nixpkgs.nixlore.dev>
In-Reply-To: <432912@nixpkgs.nixlore.dev>
References: <432912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432912/commits/3572e6dbcaf5f6516721ab50dfc84c80885e4137
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-mcp-server/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
index b3f03ea1a0f1..90378399ce2b 100644
--- a/pkgs/by-name/te/terraform-mcp-server/package.nix
+++ b/pkgs/by-name/te/terraform-mcp-server/package.nix
@@ -2,6 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "terraform-mcp-server";
@@ -23,6 +24,12 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/terraform-mcp-server" ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Terraform Model Context Protocol (MCP) Server";
     longDescription = ''
