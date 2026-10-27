From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] consul: use finalAttrs, add versionCheck
Date: Tue, 27 Oct 2026 17:12:36 +0000
Message-ID: <579719.patch.7efb3f9292fc@nixpkgs.nixlore.dev>
In-Reply-To: <579719@nixpkgs.nixlore.dev>
References: <579719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579719/commits/7efb3f9292fce9c2635418060b6fc1b0e5e0049d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e518410d12c6652ce4ef3827ab59356452c91110)
---
 pkgs/by-name/co/consul/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 9150f840b55d..020470f022bb 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -4,9 +4,10 @@
   fetchFromGitHub,
   nixosTests,
   nix-update-script,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "consul";
   version = "2.0.4";
 
@@ -21,7 +22,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "consul";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-vjGlxmruHuIfBjmw/KHOm6xoKMAsZ+fVpfx+93nFJc8=";
   };
 
@@ -37,11 +38,14 @@ buildGoModule rec {
   doCheck = false;
 
   ldflags = [
-    "-X github.com/hashicorp/consul/version.GitDescribe=v${version}"
-    "-X github.com/hashicorp/consul/version.Version=${version}"
+    "-X github.com/hashicorp/consul/version.GitDescribe=${finalAttrs.src.tag}"
+    "-X github.com/hashicorp/consul/version.Version=${finalAttrs.version}"
     "-X github.com/hashicorp/consul/version.VersionPrerelease="
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     tests = {
       inherit (nixosTests) consul;
@@ -52,7 +56,7 @@ buildGoModule rec {
 
   meta = {
     description = "Tool for service discovery, monitoring and configuration";
-    changelog = "https://github.com/hashicorp/consul/releases/tag/v${version}";
+    changelog = "https://github.com/hashicorp/consul/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://www.consul.io/";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.bsl11;
@@ -63,4 +67,4 @@ buildGoModule rec {
     ];
     mainProgram = "consul";
   };
-}
+})
