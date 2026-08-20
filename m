From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reproxy: modernize
Date: Thu, 20 Aug 2026 15:18:12 +0000
Message-ID: <554720.patch.b7319be62613@nixpkgs.nixlore.dev>
In-Reply-To: <554720@nixpkgs.nixlore.dev>
References: <554720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554720/commits/b7319be626132ab77a7871f3a639227baf5a78a9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/re/reproxy/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
index 24290988a39b..df2bbe3a4351 100644
--- a/pkgs/by-name/re/reproxy/package.nix
+++ b/pkgs/by-name/re/reproxy/package.nix
@@ -3,12 +3,15 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "reproxy";
   version = "1.7.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "umputun";
     repo = "reproxy";
@@ -22,7 +25,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X main.revision=${finalAttrs.version}"
   ];
 
@@ -36,6 +38,9 @@ buildGoModule (finalAttrs: {
     installShellCompletion completions/*
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
