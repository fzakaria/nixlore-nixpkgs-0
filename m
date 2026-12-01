From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.google-cloud-core: 2.5.0 -> 2.5.1, migrate to google-cloud-python
Date: Tue, 01 Dec 2026 00:35:04 +0000
Message-ID: <595880.patch.98a5c47dbf56@nixpkgs.nixlore.dev>
In-Reply-To: <595880@nixpkgs.nixlore.dev>
References: <595880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595880/commits/98a5c47dbf56baa0851ffeb48ab0a67ba7110d5c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-core/default.nix             | 31 +++++++++++++++----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-core/default.nix b/pkgs/development/python-modules/google-cloud-core/default.nix
index 91367569fb99..ac8cec7a95f1 100644
--- a/pkgs/development/python-modules/google-cloud-core/default.nix
+++ b/pkgs/development/python-modules/google-cloud-core/default.nix
@@ -9,20 +9,25 @@
   grpcio-status,
   mock,
   pytestCheckHook,
+
+  # update
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "google-cloud-core";
-  version = "2.5.0";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
-    repo = "python-cloud-core";
-    tag = "v${version}";
-    hash = "sha256-mB0gHxyK+g+e5I/3TRVAyQzPu005ug7fTvRNxciJ9LQ=";
+    repo = "google-cloud-python";
+    tag = "google-cloud-core-v${version}";
+    hash = "sha256-lfB544cDaywiGTV0KlecU7oEl2Gbb4Ou8UCp+YjGtOA=";
   };
 
+  sourceRoot = "${src.name}/packages/google-cloud-core";
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -50,10 +55,24 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "google.cloud" ];
 
+  # The ATOM feed loses this update most of the time due to a high update volume,
+  # so query github directly.
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "google-cloud-core-v([0-9.]+)"
+        "--use-github-releases"
+      ];
+    };
+  };
+
   meta = {
     description = "API Client library for Google Cloud: Core Helpers";
-    homepage = "https://github.com/googleapis/python-cloud-core";
-    changelog = "https://github.com/googleapis/python-cloud-core/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-core";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-core-v${version}/packages/google-cloud-core/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
