From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.15.3 -> 1.16.6
Date: Tue, 22 Sep 2026 15:30:21 +0000
Message-ID: <565896.patch.95023b9adbab@nixpkgs.nixlore.dev>
In-Reply-To: <565896@nixpkgs.nixlore.dev>
References: <565896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565896/commits/95023b9adbab601a32b051d59bcb27aa8638041a
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: file moved in PR #557625
---
 .../networking/cluster/terraform/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 9e3d6fa9ecf1..303f8e51dfec 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   makeWrapper,
   coreutils,
@@ -27,7 +27,7 @@ let
         "vendorHash"
       ];
     in
-    buildGoModule (
+    buildGo127Module (
       {
         pname = "terraform";
         inherit version vendorHash;
@@ -200,9 +200,9 @@ rec {
   mkTerraform = attrs: pluggable (generic attrs);
 
   terraform_1 = mkTerraform {
-    version = "1.15.3";
-    hash = "sha256-TyPatVcWgRbvUb9nlZ1gQXR2k8AUUubJlAAOhC9QYIc=";
-    vendorHash = "sha256-aGkIsUxKHRgz8vxNO8RhXS0CH78Q14zSVANLrBGdhWw=";
+    version = "1.16.6";
+    hash = "sha256-FG9h7CcwX2ljiVql8BQPDzbjtHtjr764r7NuH7k+9pY=";
+    vendorHash = "sha256-ZJ3Tfv1rjp0ijMjT1UD3tIW39v9IxckLW7EM/hjrI+4=";
     patches = [ ./provider-path-0_15.patch ];
     passthru = {
       inherit plugins;
