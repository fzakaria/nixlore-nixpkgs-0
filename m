From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] unpackerr: 0.16.1 -> 1.0.1
Date: Sun, 01 Nov 2026 09:01:21 +0000
Message-ID: <581672.patch.3be9abba96f6@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/3be9abba96f6ec9427a85a40a8a9d33c5db44b91
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/un/unpackerr/package.nix | 58 ++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
index ade69a20fb19..633970d11877 100644
--- a/pkgs/by-name/un/unpackerr/package.nix
+++ b/pkgs/by-name/un/unpackerr/package.nix
@@ -1,40 +1,78 @@
 {
   lib,
-  buildGo127Module,
+  buildGoModule,
+  buildNpmPackage,
+  coreutils,
   fetchFromGitHub,
   nixosTests,
   nix-update-script,
+  nodejs_26,
   versionCheckHook,
 }:
-
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "unpackerr";
-  version = "0.16.1";
+  version = "1.0.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Unpackerr";
     repo = "unpackerr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eztw5oRM2XWPg0RbJ1GDR+/7r6/10KXpNGj5ijxZzsE=";
+    hash = "sha256-iKEmEm6qnNQVEUXz0jppeZCgss5HhGzlGkpWtkFPIZM=";
   };
 
-  vendorHash = "sha256-qrBqpsmej/voXLmD9uOd2UJ2EZMEybrIWMFVg4pUcLQ=";
+  vendorHash = "sha256-fE0PrtbJbvUtoz4BWesiCh7Wx89qDLx8aMIY1TiSZfE=";
+
+  postConfigure = ''
+    cp -rT ${finalAttrs.passthru.frontend} frontend/dist
+  '';
 
   excludedPackages = [ "init/config" ];
 
   ldflags = [
     "-s"
-    "-X 'golift.io/version.Branch=${finalAttrs.version} [nixpkgs]'"
-    "-X golift.io/version.BuildUser=nixpkgs"
-    "-X golift.io/version.Version=${finalAttrs.version}"
+    "'-X=golift.io/version.Branch=${finalAttrs.version} [nixpkgs]'"
+    "-X=golift.io/version.BuildUser=nixpkgs"
+    "-X=golift.io/version.Version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  preCheck = ''
+    substituteInPlace pkg/hooks/fire_test.go pkg/unpackerr/configtest_test.go \
+      --replace-fail /bin/echo ${lib.getExe' coreutils "echo"}
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru = {
+    frontend = buildNpmPackage {
+      pname = "${finalAttrs.pname}-frontend";
+      inherit (finalAttrs) version src;
+      __structuredAttrs = true;
+      sourceRoot = "${finalAttrs.src.name}/frontend";
+      npmDepsHash = "sha256-2mgP/b1A1aGUn2T1lmno0JxL3D6c9VBnISJcsoRDZA0=";
+      nodejs = nodejs_26;
+      doCheck = true;
+      checkPhase = ''
+        runHook preCheck
+        npm test
+        runHook postCheck
+      '';
+      installPhase = ''
+        runHook preInstall
+        cp -r dist "$out"
+        runHook postInstall
+      '';
+    };
+
     tests = { inherit (nixosTests) unpackerr; };
-    updateScript = nix-update-script { };
+
+    updateScript = nix-update-script {
+      extraArgs = lib.cli.toCommandLineGNU { } { subpackage = "frontend"; };
+    };
   };
 
   meta = {
