From: "Jono" <jono@foodnotblogs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coolify-cli: address review feedback
Date: Mon, 16 Mar 2026 04:20:41 +0000
Message-ID: <500295.patch.267cdcb4251e@nixpkgs.nixlore.dev>
In-Reply-To: <500295@nixpkgs.nixlore.dev>
References: <500295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500295/commits/267cdcb4251efb3cc0ccdacffaeca18a8579f70d
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- drop redundant -w ldflag (covered by -s)
- add versionCheckHook
- enable __structuredAttrs
---
 pkgs/by-name/co/coolify-cli/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coolify-cli/package.nix b/pkgs/by-name/co/coolify-cli/package.nix
index 47754dfce546..3a56095a0a22 100644
--- a/pkgs/by-name/co/coolify-cli/package.nix
+++ b/pkgs/by-name/co/coolify-cli/package.nix
@@ -2,12 +2,15 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "coolify-cli";
   version = "1.4.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "coollabsio";
     repo = "coolify-cli";
@@ -23,10 +26,13 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X github.com/coollabsio/coolify-cli/internal/version.version=${finalAttrs.version}"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
   meta = {
     description = "CLI for managing Coolify instances";
     homepage = "https://github.com/coollabsio/coolify-cli";
