From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitsnip: 0.1.1 -> 0.2.1
Date: Sat, 07 Nov 2026 21:53:31 +0000
Message-ID: <584708.patch.01a53f5be172@nixpkgs.nixlore.dev>
In-Reply-To: <584708@nixpkgs.nixlore.dev>
References: <584708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584708/commits/01a53f5be172d50a6465e9aa1b269019731827b2
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitsnip/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/gitsnip/package.nix b/pkgs/by-name/gi/gitsnip/package.nix
index 6819055722b0..d7bb90d1cb56 100644
--- a/pkgs/by-name/gi/gitsnip/package.nix
+++ b/pkgs/by-name/gi/gitsnip/package.nix
@@ -1,22 +1,24 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
 }:
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "gitsnip";
-  version = "0.1.1";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "dagimg-dot";
     repo = "gitsnip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-90lM9MPX45W513EQ5qH+s86nIWjTpQw6OIAzvTLU+4w=";
+    hash = "sha256-SJQo8IXKjM28q7HqpB29UExeDB1BpeaVpA+Bv8XN4bI=";
   };
 
-  vendorHash = "sha256-m5mBubfbXXqXKsygF5j7cHEY+bXhAMcXUts5KBKoLzM=";
+  vendorHash = "sha256-9eQJkUmVhIjlTSG0YXQ+SLeGAYtPgQsVbjxiwYCYogE=";
 
   ldflags = [
     "-s -w"
@@ -25,12 +27,18 @@ buildGoModule (finalAttrs: {
     "-X github.com/dagimg-dot/gitsnip/internal/cli.builtBy=nixpkgs"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  # TestVersion expects the "upstream dev" build string. The version is already checked by the versionCheckHook.
+  checkFlags = [ "-skip=^TestVersion$" ];
+
+  # httptest.NewServer binds loopback, but the Darwin sandbox denies access by default.
+  __darwinAllowLocalNetworking = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CLI tool to download specific folders from a git repository";
     homepage = "https://github.com/dagimg-dot/gitsnip/";
