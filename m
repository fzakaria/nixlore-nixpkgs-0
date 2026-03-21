From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kratos: add version check
Date: Sat, 21 Mar 2026 20:44:47 +0000
Message-ID: <502026.patch.b30c782d9e3f@nixpkgs.nixlore.dev>
In-Reply-To: <502026@nixpkgs.nixlore.dev>
References: <502026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502026/commits/b30c782d9e3f609f903957048808b0c92d2cd263
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* fix ldflag version to match expected pattern
* introduce `versionCheckPhase`
* discovered why `doCheck` has been set to false, resolve this at a
  later time
---
 pkgs/by-name/kr/kratos/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/kratos/package.nix b/pkgs/by-name/kr/kratos/package.nix
index 12b444b5c5f5..59771ff580e0 100644
--- a/pkgs/by-name/kr/kratos/package.nix
+++ b/pkgs/by-name/kr/kratos/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   lib,
   stdenv,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -24,9 +25,12 @@ buildGoModule (finalAttrs: {
 
   # Pass versioning information via ldflags
   ldflags = [
-    "-X github.com/ory/kratos/driver/config.Version=${finalAttrs.version}"
+    "-X github.com/ory/kratos/driver/config.Version=v${finalAttrs.version}"
   ];
 
+  # large portion of tests fail due to:
+  #     provider.go:39: building the Go binary returned error: exit status 1
+  #        cannot find module providing package github.com/ory/x/jsonnetsecure/cmd: import lookup disabled by -mod=vendor
   doCheck = false;
 
   preBuild = ''
@@ -43,6 +47,10 @@ buildGoModule (finalAttrs: {
     substituteInPlace Makefile --replace-fail '/usr/bin/env bash' '${stdenv.shell}'
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "version" ];
+
   meta = {
     mainProgram = "kratos";
     description = "API-first Identity and User Management system that is built according to cloud architecture best practices";
