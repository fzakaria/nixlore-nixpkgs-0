From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.google-cloud-core: migrate to finalAttrs
Date: Tue, 01 Dec 2026 00:35:06 +0000
Message-ID: <595880.patch.9aa7a8bd1143@nixpkgs.nixlore.dev>
In-Reply-To: <595880@nixpkgs.nixlore.dev>
References: <595880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595880/commits/9aa7a8bd1143c073dda2286a000565c82c85b831
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-core/default.nix     | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-core/default.nix b/pkgs/development/python-modules/google-cloud-core/default.nix
index 6a35db719795..40abccac6f3d 100644
--- a/pkgs/development/python-modules/google-cloud-core/default.nix
+++ b/pkgs/development/python-modules/google-cloud-core/default.nix
@@ -14,7 +14,7 @@
   nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "google-cloud-core";
   version = "2.5.1";
   pyproject = true;
@@ -22,11 +22,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
-    tag = "google-cloud-core-v${version}";
+    tag = "google-cloud-core-v${finalAttrs.version}";
     hash = "sha256-lfB544cDaywiGTV0KlecU7oEl2Gbb4Ou8UCp+YjGtOA=";
   };
 
-  sourceRoot = "${src.name}/packages/google-cloud-core";
+  sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-core";
 
   build-system = [ setuptools ];
 
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     mock
     pytestCheckHook
   ]
-  ++ optional-dependencies.grpc;
+  ++ finalAttrs.passthru.optional-dependencies.grpc;
 
   # prevent google directory from shadowing google imports
   preCheck = ''
@@ -72,8 +72,8 @@ buildPythonPackage rec {
   meta = {
     description = "API Client library for Google Cloud: Core Helpers";
     homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-core";
-    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-core-v${version}/packages/google-cloud-core/CHANGELOG.md";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${finalAttrs.src.tag}/packages/google-cloud-core/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sarahec ];
   };
-}
+})
