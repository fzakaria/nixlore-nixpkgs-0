From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: fix cross build
Date: Mon, 02 Nov 2026 16:25:03 +0000
Message-ID: <582300.patch.b78012d61efe@nixpkgs.nixlore.dev>
In-Reply-To: <582300@nixpkgs.nixlore.dev>
References: <582300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582300/commits/b78012d61efe4f216d75cf7625a15072cd721fc7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lc/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 342423030a31..83709641f383 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -20,6 +20,9 @@
   symbolPrefix ? "AWS_LC",
   # This option might lead to OpenSSL being silently swapped to AWS-LC. Only use it if you know what you are doing.
   withOpenSSLShim ? false,
+  # Testing
+  pkgsStatic,
+  pkgsCross,
 }:
 
 let
@@ -69,11 +72,13 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  env.GOFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-ldflags=-linkmode=external";
+
+  depsBuildBuild = [ go ];
   nativeBuildInputs = [
     writableTmpDirAsHomeHook
     cmake
     ninja
-    go
     perl
   ]
   ++ lib.optionals withRustBindings [
@@ -132,7 +137,13 @@ stdenv.mkDerivation (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   passthru = {
-    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      # Test packages
+      firecracker-static = pkgsStatic.firecracker;
+      static = pkgsStatic.aws-lc;
+      cross = pkgsCross.aarch64-multiplatform.aws-lc;
+    };
     updateScript = nix-update-script { };
   };
 
