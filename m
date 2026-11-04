From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.google-cloud-spanner: migrate to google-cloud-python
Date: Wed, 04 Nov 2026 20:38:41 +0000
Message-ID: <583315.patch.1338fe20ebab@nixpkgs.nixlore.dev>
In-Reply-To: <583315@nixpkgs.nixlore.dev>
References: <583315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583315/commits/1338fe20ebab2f7a04a522161e246b974b556142
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-spanner/default.nix          | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-spanner/default.nix b/pkgs/development/python-modules/google-cloud-spanner/default.nix
index 1be819d9dd98..42c92b98fe71 100644
--- a/pkgs/development/python-modules/google-cloud-spanner/default.nix
+++ b/pkgs/development/python-modules/google-cloud-spanner/default.nix
@@ -30,6 +30,9 @@
   mock,
   pytest-asyncio,
   pytestCheckHook,
+
+  # update
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -39,11 +42,13 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "googleapis";
-    repo = "python-spanner";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-QWBl7X/cKGds617IrHKaIteOnqgwB83jgfi8j/ESUws=";
+    repo = "google-cloud-python";
+    tag = "google-cloud-spanner-v${finalAttrs.version}";
+    hash = "sha256-ZyKCjIpLz8nvUMrbJWlqfA+4OSsdww9RPL3AcpvdNYQ=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-spanner";
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
@@ -140,10 +145,24 @@ buildPythonPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  # The ATOM feed loses this update most of the time due to a high update volume,
+  # so query github directly.
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "google-cloud-spanner-v([0-9.]+)"
+        "--use-github-releases"
+      ];
+    };
+  };
+
   meta = {
     description = "Cloud Spanner API client library";
-    homepage = "https://github.com/googleapis/python-spanner";
-    changelog = "https://github.com/googleapis/python-spanner/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-spanner";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-spanner-v${finalAttrs.version}/packages/google-cloud-spanner/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.sarahec ];
   };
