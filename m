From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] consul: 2.0.4 -> 2.1.0
Date: Tue, 27 Oct 2026 17:12:37 +0000
Message-ID: <579719.patch.8231a07a3427@nixpkgs.nixlore.dev>
In-Reply-To: <579719@nixpkgs.nixlore.dev>
References: <579719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579719/commits/8231a07a342741b74447ac6b0efde41f878ef828
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops version.GitDescribe from ldflags, which was removed upstream in
consul version v1.9.0
https://github.com/hashicorp/consul/pull/8310

Drops version.Version and version.VersionPrerelease from ldflags, which
were removed upstream in consul version v1.15.0 and replaced with an
embedded VERSION which cannot be overridden via -X.
https://github.com/hashicorp/consul/pull/15631

(cherry picked from commit adc8bedcc7a5c7ba676f656618a29b241602ca51)
---
 pkgs/by-name/co/consul/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 020470f022bb..0d3b12e6e7af 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "consul";
-  version = "2.0.4";
+  version = "2.1.0";
 
   # Note: Currently only release tags are supported, because they have the Consul UI
   # vendored. See
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
     owner = "hashicorp";
     repo = "consul";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vjGlxmruHuIfBjmw/KHOm6xoKMAsZ+fVpfx+93nFJc8=";
+    hash = "sha256-fXkp9/EyZ/SqyUnxXZw/zwf9MO0dmO0Mpbmrygnw3oQ=";
   };
 
   # This corresponds to paths with package main - normally unneeded but consul
@@ -33,16 +33,10 @@ buildGoModule (finalAttrs: {
     "connect/certgen"
   ];
 
-  vendorHash = "sha256-rUYjQqEoZ4RzhJIGYot7LXbwLFmfWEie8F7F6Oczh4Q=";
+  vendorHash = "sha256-KPZzFrI9mhe152et9/VGamUCNMbpVlNF2c5VaPQWwz4=";
 
   doCheck = false;
 
-  ldflags = [
-    "-X github.com/hashicorp/consul/version.GitDescribe=${finalAttrs.src.tag}"
-    "-X github.com/hashicorp/consul/version.Version=${finalAttrs.version}"
-    "-X github.com/hashicorp/consul/version.VersionPrerelease="
-  ];
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
