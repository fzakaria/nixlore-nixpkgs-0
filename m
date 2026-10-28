From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skopeo: enable unit tests, improve packaging
Date: Wed, 28 Oct 2026 11:39:01 +0000
Message-ID: <580014.patch.088e405ba720@nixpkgs.nixlore.dev>
In-Reply-To: <580014@nixpkgs.nixlore.dev>
References: <580014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580014/commits/088e405ba720ca466f3d82403f9321040762dcbd
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables upstream unit tests that don't need network. Swaps
testers.testVersion for versionCheckHook. Sets non-executable permission
on installed policy JSON files. Override skopeo input on dockerTools
with package under test. Use finalAttrs.
---
 pkgs/by-name/sk/skopeo/package.nix | 42 +++++++++++++++++-------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sk/skopeo/package.nix b/pkgs/by-name/sk/skopeo/package.nix
index 553d396023eb..88a276411f08 100644
--- a/pkgs/by-name/sk/skopeo/package.nix
+++ b/pkgs/by-name/sk/skopeo/package.nix
@@ -8,23 +8,21 @@
   btrfs-progs,
   pkg-config,
   go-md2man,
-  installShellFiles,
-  makeWrapper,
+  makeBinaryWrapper,
   fuse-overlayfs,
   dockerTools,
   runCommand,
-  testers,
-  skopeo,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "skopeo";
   version = "1.24.1";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
     owner = "podman-container-tools";
     repo = "skopeo";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-jLKbo6+xgHaMkMimbGIni5iZcVyeMF8wHTI594UkHQI=";
   };
 
@@ -35,13 +33,10 @@ buildGoModule rec {
 
   vendorHash = null;
 
-  doCheck = false;
-
   nativeBuildInputs = [
     pkg-config
     go-md2man
-    installShellFiles
-    makeWrapper
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -72,7 +67,7 @@ buildGoModule rec {
     PREFIX=${placeholder "out"} make install-completions
   ''
   + ''
-    install ${passthru.policy}/default-policy.json -Dt $out/etc/containers
+    install -m644 ${finalAttrs.passthru.policy}/default-policy.json -Dt $out/etc/containers
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/skopeo \
@@ -82,20 +77,31 @@ buildGoModule rec {
     runHook postInstall
   '';
 
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    make test-unit-local
+    runHook postCheck
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     policy = runCommand "policy" { } ''
-      install ${src}/default-policy.json -Dt $out
+      install -m644 ${finalAttrs.src}/default-policy.json -Dt $out
     '';
     tests = {
-      version = testers.testVersion {
-        package = skopeo;
-      };
-      inherit (dockerTools.examples) testNixFromDockerHub;
+      testNixFromDockerHub =
+        (dockerTools.override {
+          skopeo = finalAttrs.finalPackage;
+        }).examples.testNixFromDockerHub;
     };
   };
 
   meta = {
-    changelog = "https://github.com/podman-container-tools/skopeo/releases/tag/${src.rev}";
+    changelog = "https://github.com/podman-container-tools/skopeo/releases/tag/${finalAttrs.src.tag}";
     description = "Command line utility for various operations on container images and image repositories";
     mainProgram = "skopeo";
     homepage = "https://github.com/podman-container-tools/skopeo";
@@ -107,4 +113,4 @@ buildGoModule rec {
     teams = [ lib.teams.podman ];
     license = lib.licenses.asl20;
   };
-}
+})
