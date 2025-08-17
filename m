From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] src-cli: use versionCheckHook
Date: Sun, 17 Aug 2025 01:10:45 +0000
Message-ID: <434354.patch.8c48f7d48127@nixpkgs.nixlore.dev>
In-Reply-To: <434354@nixpkgs.nixlore.dev>
References: <434354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434354/commits/8c48f7d48127c3b2c2f398d85f9289fbfd0cdf92
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/src-cli/package.nix | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sr/src-cli/package.nix b/pkgs/by-name/sr/src-cli/package.nix
index 6dbf68b07e89..f8f95c608542 100644
--- a/pkgs/by-name/sr/src-cli/package.nix
+++ b/pkgs/by-name/sr/src-cli/package.nix
@@ -2,10 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  stdenv,
-  xorg,
-  testers,
-  src-cli,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule rec {
@@ -21,9 +19,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-bpfDnVqJoJi9WhlA6TDWAhBRkbbQn1BHfnLJ8BTmhGM=";
 
-  subPackages = [
-    "cmd/src"
-  ];
+  subPackages = [ "cmd/src" ];
 
   ldflags = [
     "-s"
@@ -31,12 +27,13 @@ buildGoModule rec {
     "-X=github.com/sourcegraph/src-cli/internal/version.BuildTag=${version}"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = src-cli;
-      command = "src version -client-only";
-    };
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckScript = "${placeholder "out"}/bin/src version -client-only";
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
 
   meta = with lib; {
     description = "Sourcegraph CLI";
