From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] atmos: enable tests, fix version check
Date: Sat, 01 Aug 2026 20:07:48 +0000
Message-ID: <548184.patch.e2d1123bc70c@nixpkgs.nixlore.dev>
In-Reply-To: <548184@nixpkgs.nixlore.dev>
References: <548184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548184/commits/e2d1123bc70ce5bbd580fc1e5c0ff0b2c2ddbb77
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atmos/package.nix | 27 +++++++++------------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index 70a55f1e6f91..b0e4476e3a84 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  terraform,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -25,32 +25,23 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/cloudposse/atmos/cmd.Version=v${finalAttrs.version}"
+    "-X github.com/cloudposse/atmos/pkg/version.Version=v${finalAttrs.version}"
   ];
 
-  nativeCheckInputs = [ terraform ];
+  nativeCheckInputs = [ versionCheckHook ];
 
   preCheck = ''
     # Remove tests that depend on a network connection.
     rm -f \
-      pkg/vender/component_vendor_test.go \
+      main_hooks_and_keychain_store_integration_test.go \
+      main_hooks_and_store_integration_test.go \
+      main_plan_diff_integration_test.go \
       pkg/atlantis/atlantis_generate_repo_config_test.go \
-      pkg/describe/describe_affected_test.go
+      pkg/describe/describe_affected_test.go \
+      pkg/vender/component_vendor_test.go
   '';
 
-  # depend on a network connection.
-  doCheck = false;
-
-  # depend on a network connection.
-  doInstallCheck = false;
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/atmos version | grep "v${finalAttrs.version}"
-
-    runHook postInstallCheck
-  '';
+  doInstallCheck = true;
 
   meta = {
     homepage = "https://atmos.tools";
