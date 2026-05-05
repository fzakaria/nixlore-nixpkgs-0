From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.opensfm: add passthru.tests
Date: Tue, 05 May 2026 02:49:15 +0000
Message-ID: <516715.patch.45b61eaae744@nixpkgs.nixlore.dev>
In-Reply-To: <516715@nixpkgs.nixlore.dev>
References: <516715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516715/commits/45b61eaae7445c3bb042557aebf8334ba07058e4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opensfm/default.nix        | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index 119c4a5d8917..2a7a13e7924c 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -146,6 +146,27 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "opensfm" ];
 
+  # https://opensfm.org/docs/using.html#quickstart
+  passthru.tests = lib.genAttrs' [ "berlin" "lund" ] (
+    name:
+    lib.nameValuePair "integration-test-${name}" (
+      runCommand "opensfm-integration-test-${name}"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          set -euo pipefail
+          opensfm --help
+          cp -r ${srcOnly finalAttrs.finalPackage}/data/${name} data
+          chmod -R +w data/
+          bash -x $(command -v opensfm_run_all) data/
+          if [[ -s data/camera_models.json && -s data/undistorted/reconstruction.json ]]; then
+            touch $out
+          fi
+        ''
+    )
+  );
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     maintainers = [
