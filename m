From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openfga: modernize
Date: Sat, 17 Oct 2026 06:12:09 +0000
Message-ID: <575139.patch.7232a589f045@nixpkgs.nixlore.dev>
In-Reply-To: <575139@nixpkgs.nixlore.dev>
References: <575139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575139/commits/7232a589f04567ec7b79e5ec77870dc3849bd9b5
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openfga/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
index 57065ce17a64..be71bda96efa 100644
--- a/pkgs/by-name/op/openfga/package.nix
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -3,6 +3,8 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -12,12 +14,14 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "openfga";
     repo = "openfga";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-LCFPfmdg2YWHn9xtyjoTi8+o0Y/5rZ2FqTahNcB1wr0=";
   };
 
   vendorHash = "sha256-O7hh2FGNg0uf0HlDOEqh4joidAYBcOiwhoCuOkIWrn8=";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
   ldflags =
@@ -44,8 +48,15 @@ buildGoModule (finalAttrs: {
     installShellCompletion $completions_dir/*
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "High performance and flexible authorization/permission engine built for developers and inspired by Google Zanzibar";
+    changelog = "https://github.com/openfga/openfga/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://openfga.dev/";
     license = lib.licenses.asl20;
     mainProgram = "openfga";
