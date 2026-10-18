From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.google-cloud-error-reporting: 3.14.0 -> 3.17.0
Date: Sun, 18 Oct 2026 23:12:31 +0000
Message-ID: <575783.patch.c1e88860f77d@nixpkgs.nixlore.dev>
In-Reply-To: <575783@nixpkgs.nixlore.dev>
References: <575783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575783/commits/c1e88860f77d2430cb3a245ecd4d17ae57321bdb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-error-reporting/default.nix  | 31 ++++++++++++++-----
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
index c6c544980b30..2d1fe39ba018 100644
--- a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
+++ b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
@@ -17,20 +17,25 @@
   mock,
   pytest-asyncio,
   pytestCheckHook,
+
+  # passthru
+  nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-cloud-error-reporting";
-  version = "1.14.0";
+  version = "1.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
-    repo = "python-error-reporting";
-    tag = "v${version}";
-    hash = "sha256-do/pxm+Bo2c57ehg1cRlpax+UggSUMv8WSK30sXhHpo=";
+    repo = "google-cloud-python";
+    tag = "google-cloud-error-reporting-v${finalAttrs.version}";
+    hash = "sha256-b0FYupZU0ZNeIL9xJIqEXgg7ToRCQLjiswJ67YzX7OI=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-error-reporting";
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [ "protobuf" ];
@@ -68,11 +73,21 @@ buildPythonPackage rec {
     "google.cloud.errorreporting_v1beta1"
   ];
 
+  # The ATOM feed loses this update most of the time due to a high update volume,
+  # so query github directly.
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "google-cloud-error-reporting-v([0-9.]+)"
+      "--use-github-releases"
+    ];
+  };
+
   meta = {
     description = "Stackdriver Error Reporting API client library";
-    homepage = "https://github.com/googleapis/python-error-reporting";
-    changelog = "https://github.com/googleapis/python-error-reporting/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-error-reporting";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${finalAttrs.src.tag}/packages/google-cloud-error-reporting/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.sarahec ];
   };
-}
+})
