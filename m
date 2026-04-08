From: "hulr" <hulr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwe: 0.0.64 -> 0.0.67
Date: Wed, 08 Apr 2026 19:37:57 +0000
Message-ID: <508044.patch.a2d3b3dd86e6@nixpkgs.nixlore.dev>
In-Reply-To: <508044@nixpkgs.nixlore.dev>
References: <508044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508044/commits/a2d3b3dd86e61fb3125386a2ecf389f5029ef322
X-GitHub-Login: hulr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwe/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
index e72644f559ce..1f7627403802 100644
--- a/pkgs/by-name/iw/iwe/package.nix
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iwe";
-  version = "0.0.64";
+  version = "0.0.67";
 
   src = fetchFromGitHub {
     owner = "iwe-org";
     repo = "iwe";
     tag = "iwe-v${finalAttrs.version}";
-    hash = "sha256-aqoUTatYUUFKw3ZQYagQ0KchQM3JMgSzL/hG6CiyG9U=";
+    hash = "sha256-/irCQgMDuO2boitdTyl4OlkMvuyFPfsTx8Jo/VhLYuw=";
   };
 
-  cargoHash = "sha256-iTudRDC53wZvWwuPYGG3rQfsC/th+3FwpiqZsZnbekg=";
+  cargoHash = "sha256-oAIF+ekKzvfT7WzQ+PE4RWUUMMDkBOFBdgwUMXBZsFk=";
 
   cargoBuildFlags = [
     "--package=iwe"
@@ -28,14 +28,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace crates/iwe/tests/common.rs --replace-fail \
       'binary_path.push("target");' \
       'binary_path.push("target/${stdenv.hostPlatform.rust.rustcTarget}");'
-
-    # Tests here are looking for /usr to exist, which is not present in a build environment
-    substituteInPlace crates/iwes/tests/transform_test.rs --replace-fail \
-      'cwd: Some("/usr".to_string()),' \
-      'cwd: Some("/tmp".to_string()),'
-    substituteInPlace crates/iwes/tests/transform_test.rs --replace-fail \
-      'vec![uri(1).to_edit("/usr\n")]' \
-      'vec![uri(1).to_edit("/tmp\n")]'
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
