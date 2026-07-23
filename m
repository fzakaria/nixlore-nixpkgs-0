From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <jribeiro@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] terragrunt: 1.0.5 -> 1.0.6
Date: Thu, 23 Jul 2026 00:14:19 +0000
Message-ID: <544720.patch.568261f7af58@nixpkgs.nixlore.dev>
In-Reply-To: <544720@nixpkgs.nixlore.dev>
References: <544720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544720/commits/568261f7af58368988199a66d7dd15feaa1b1bf1
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gruntwork-io/terragrunt/releases/tag/v1.0.6

gruntwork-io/terragrunt#6180 moved the version variable (used by the
`--version` flag) to `internal/version`; update `ldflags` accordingly.
---
 pkgs/by-name/te/terragrunt/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index 2a0a5fde84fd..577324a206aa 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HKxWRAawT/r081ww/AoVtVDD43XxEPSRx8GCrIB/cYc=";
+    hash = "sha256-Rhul6qRX7aZtsc01DF/92kGgxqRXi6hRm4co8I9/OFA=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-h1DrVYR8Ob1VVV8g3jbxZWAvyOhS4oNlkktZMdhRXmI=";
+  vendorHash = "sha256-8hI+6Dv6mgHvLyyJW5+uCUEioWm1c1r1a3d8RVZeBag=";
 
   excludedPackages = [ "test/flake" ];
 
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-X github.com/gruntwork-io/go-commons/version.Version=v${finalAttrs.version}"
+    "-X github.com/gruntwork-io/terragrunt/internal/version.Version=v${finalAttrs.version}"
     "-extldflags '-static'"
   ];
 
