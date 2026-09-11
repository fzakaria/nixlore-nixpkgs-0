From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dexter: modernize
Date: Fri, 11 Sep 2026 22:33:03 +0000
Message-ID: <562412.patch.78e582b99d3f@nixpkgs.nixlore.dev>
In-Reply-To: <562412@nixpkgs.nixlore.dev>
References: <562412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562412/commits/78e582b99d3f26d98b298210e41c4fcc66f0a2bf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/de/dexter/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/dexter/package.nix b/pkgs/by-name/de/dexter/package.nix
index 80bb6459224f..4a32e875895f 100644
--- a/pkgs/by-name/de/dexter/package.nix
+++ b/pkgs/by-name/de/dexter/package.nix
@@ -4,12 +4,15 @@
   installShellFiles,
   lib,
   stdenv,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "dexter";
   version = "0.7.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "remoteoss";
     repo = "dexter";
@@ -22,7 +25,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -37,10 +39,12 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/dexter completion zsh)
   '';
 
-  __structuredAttrs = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
 
   meta = {
-    description = "A fast, full-featured Elixir LSP optimized for large codebases";
+    description = "Fast, full-featured Elixir LSP optimized for large codebases";
     homepage = "https://github.com/remoteoss/dexter";
     changelog = "https://github.com/remoteoss/dexter/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
