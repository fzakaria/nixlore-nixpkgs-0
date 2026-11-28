From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] styx-cli: 1.0.1 -> 4.0.0
Date: Sat, 28 Nov 2026 21:15:59 +0000
Message-ID: <594722.patch.e52bb764b031@nixpkgs.nixlore.dev>
In-Reply-To: <594722@nixpkgs.nixlore.dev>
References: <594722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594722/commits/e52bb764b031043192117251527d14c315513036
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/styx-cli/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/styx-cli/package.nix b/pkgs/by-name/st/styx-cli/package.nix
index 495714be7e3f..5cccb344c4d1 100644
--- a/pkgs/by-name/st/styx-cli/package.nix
+++ b/pkgs/by-name/st/styx-cli/package.nix
@@ -8,29 +8,27 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "styx-cli";
-  version = "1.0.1";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "bearcove";
     repo = "styx";
     tag = "styx-cli-v${finalAttrs.version}";
-    hash = "sha256-1XS1voPdqr2GJSsOdm93alknS5vwdoFi1WF9bzMCf0o=";
+    hash = "sha256-uvOUKbJUTDy9ejJI47Zl3JYi8YNISWWeC/IBjxRK47U=";
   };
 
-  cargoHash = "sha256-7eqw0Qjj2VV2KYGSOVoLl8nyuMCTMpLte2lVL7MQPpI=";
+  postPatch = ''
+    patchShebangs ./scripts
+  '';
+
+  cargoHash = "sha256-9HJ6snG4+naBa2c0j+hAXUNnaEfzTaLZ7eU/XYCiCSQ=";
 
   cargoBuildFlags = [
     "--package"
     "styx-cli"
   ];
 
-  checkFlags = [
-    # These tests don't like nix's build environment
-    "--skip=error::tests::test_missing_field_diagnostic"
-    "--skip=error::tests::test_unknown_field_diagnostic"
-    "--skip=error::tests::test_ariadne_config_respects_no_color_env"
-    "--skip=error::tests::test_invalid_scalar_diagnostic"
-  ];
+  useNextest = true;
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
