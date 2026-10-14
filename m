From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf: 2.73.2 -> 3.8.0
Date: Wed, 14 Oct 2026 00:59:19 +0000
Message-ID: <573838.patch.30d758d56cea@nixpkgs.nixlore.dev>
In-Reply-To: <573838@nixpkgs.nixlore.dev>
References: <573838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573838/commits/30d758d56cea85fd0a7e2554933432beba184e98
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf/package.nix | 35 ++++++++++----------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
index c3c99fe9fb1f..90c235b3d506 100644
--- a/pkgs/by-name/we/werf/package.nix
+++ b/pkgs/by-name/we/werf/package.nix
@@ -4,23 +4,24 @@
   fetchFromGitHub,
   installShellFiles,
   lib,
+  nix-update-script,
   stdenv,
   versionCheckHook,
-  writableTmpDirAsHomeHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "werf";
-  version = "2.73.2";
+  version = "3.8.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "werf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OadbfQ0onCAFtPuDkgxxdNoqAElHbMHoNTqSAXEEAcQ=";
+    hash = "sha256-7k3zT7O/XvOMVr+yfQjl4hYs3ItTfFgkfxc5dBWEq+4=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-twmFBZ+uDk/43N5Fy7hq3OWjG1eKaSswgqj11pLhY5Y=";
+  vendorHash = "sha256-0zgQqYFo8K3bIEBTY/woYHB1L9yWsVErT7naodV/voY=";
 
   nativeBuildInputs = [ installShellFiles ];
   buildInputs =
@@ -34,7 +35,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/werf/werf/v2/pkg/werf.Version=v${finalAttrs.version}"
+    "-X github.com/werf/werf/v3/pkg/werf.Version=v${finalAttrs.version}"
   ]
   ++ lib.optionals (finalAttrs.env.CGO_ENABLED == 1) [
     "-extldflags=-static"
@@ -49,7 +50,6 @@ buildGoModule (finalAttrs: {
     "dfssh"
   ]
   ++ lib.optionals (finalAttrs.env.CGO_ENABLED == 1) [
-    "cni"
     "exclude_graphdriver_devicemapper"
     "netgo"
     "no_devmapper"
@@ -57,24 +57,9 @@ buildGoModule (finalAttrs: {
     "static_build"
   ];
 
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
-  preCheck = ''
-    # Test all packages.
-    unset subPackages
-
-    # Remove tests that fail or require external services.
-    rm -rf \
-      integration/suites \
-      pkg/container_backend/buildah_backend_data_archives_test.go \
-      pkg/true_git/*_test.go \
-      pkg/werf/exec/*_test.go \
-      test/e2e \
-      test/legacy_e2e
-  ''
-  + lib.optionalString (finalAttrs.env.CGO_ENABLED == 0) ''
-    # A workaround for osusergo.
-    export USER=nixbld
-  '';
+  # As of 3.0.0 tests are way to burdensome to maintain because of a bespoke way
+  # they are handled and a general sandbox incompatability.
+  doCheck = false;
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -88,6 +73,8 @@ buildGoModule (finalAttrs: {
     done
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
   meta = {
     description = "GitOps delivery tool";
     longDescription = ''
