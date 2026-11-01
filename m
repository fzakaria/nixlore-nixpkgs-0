From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yopass: 14.9.0 -> 16.0.1
Date: Sun, 01 Nov 2026 15:00:30 +0000
Message-ID: <581794.patch.6604d1a7461c@nixpkgs.nixlore.dev>
In-Reply-To: <581794@nixpkgs.nixlore.dev>
References: <581794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581794/commits/6604d1a7461ca01434fad74dd0c5c679207b1fdf
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jhaals/yopass/releases/tag/16.0.1

Upstream now requires Go 1.27.3, hence buildGoLatestModule, and added
a go.work for the AWS CDK deployment that makes `go mod vendor` refuse
to run, hence GOWORK=off.

Assisted-by: Claude Sonnet 5 / Fable 5
---
 pkgs/by-name/yo/yopass/package.nix | 14 +++++++++-----
 pkgs/by-name/yo/yopass/website.nix |  2 +-
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/yo/yopass/package.nix b/pkgs/by-name/yo/yopass/package.nix
index 7ebac527f019..b477322d8a6f 100644
--- a/pkgs/by-name/yo/yopass/package.nix
+++ b/pkgs/by-name/yo/yopass/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGoModule,
+  buildGoLatestModule,
   callPackage,
   fetchFromGitHub,
   makeBinaryWrapper,
@@ -7,23 +7,27 @@
   nixosTests,
 }:
 let
-  version = "14.9.0";
+  version = "16.0.1";
   src = fetchFromGitHub {
     owner = "jhaals";
     repo = "yopass";
     tag = version;
-    hash = "sha256-QGa6T0XNQaYIKyhGSnBNMjEaJk9JgEldxdv974lMtBU=";
+    hash = "sha256-wnVoEOfx2OKkkm3FAZEIntt2xq0Kqi4RhCjLjeeHsFM=";
   };
 
   website = callPackage ./website.nix { inherit src version; };
 in
-buildGoModule (finalAttrs: {
+buildGoLatestModule (finalAttrs: {
   inherit version src;
   pname = "yopass";
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-CFo/rI6M7pbjVK0AtL92UyehNgobfWkw61tDNvqpCLY=";
+  # go.work only adds deploy/cdk (AWS Lambda deployment); go mod vendor
+  # refuses to run in workspace mode.
+  env.GOWORK = "off";
+
+  vendorHash = "sha256-FwKL2yQ62wZnDouQv3xt4cRi4rf+42SMSzXbm/T52+k=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
diff --git a/pkgs/by-name/yo/yopass/website.nix b/pkgs/by-name/yo/yopass/website.nix
index 185f607699df..dcb86bf21f6e 100644
--- a/pkgs/by-name/yo/yopass/website.nix
+++ b/pkgs/by-name/yo/yopass/website.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-/SHl/U/iVdzF+PojOFdO3z/yX4uuts438DKQcycn8Ik=";
+    hash = "sha256-pu/XLl7xgpVPWTqPB6Fkr6GZhbtQZjCQ1xccCgFmIRo=";
   };
 
   nativeBuildInputs = [
