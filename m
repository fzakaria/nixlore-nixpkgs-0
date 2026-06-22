From: "sarin" <me@s4r.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realm: 2.8.0 -> 2.9.4
Date: Mon, 22 Jun 2026 02:57:03 +0000
Message-ID: <534106.patch.bec43db02ce1@nixpkgs.nixlore.dev>
In-Reply-To: <534106@nixpkgs.nixlore.dev>
References: <534106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534106/commits/bec43db02ce1490a6642ccbb860c5af3f0ce9201
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a8eb19051d11e5401206aafa063e5f9325ea19d)
---
 pkgs/by-name/re/realm/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/realm/package.nix b/pkgs/by-name/re/realm/package.nix
index 68ae0088e60a..d3049faa4da3 100644
--- a/pkgs/by-name/re/realm/package.nix
+++ b/pkgs/by-name/re/realm/package.nix
@@ -1,4 +1,5 @@
 {
+  cmake,
   lib,
   rustPlatform,
   fetchFromGitHub,
@@ -8,16 +9,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "realm";
-  version = "2.8.0";
+  version = "2.9.4";
 
   src = fetchFromGitHub {
     owner = "zhboner";
     repo = "realm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7hOy+bqWoVyI2xGJ0eY7GvyIYykr6VP8d3ZYtY/jGPI=";
+    hash = "sha256-gnsFqWhJOMKUaSWfRmHBksw3uWFP0smRhEbPLriEmlk=";
   };
 
-  cargoHash = "sha256-yR+ayseoUYpK9lUFRP0OLrp1+LUrtPnxiPRvjDFSNgo=";
+  cargoHash = "sha256-b/cG6fGoAdhvmZXSQv/QkY3QKiMT7YcfEGohZSbk0q8=";
+
+  nativeBuildInputs = [
+    cmake
+    rustPlatform.bindgenHook
+  ];
 
   env.RUSTC_BOOTSTRAP = 1;
 
