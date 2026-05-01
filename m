From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-auth-oauthlib: 1.2.4 -> 1.3.1
Date: Fri, 01 May 2026 17:01:11 +0000
Message-ID: <515542.patch.ff4a2fcd795a@nixpkgs.nixlore.dev>
In-Reply-To: <515542@nixpkgs.nixlore.dev>
References: <515542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515542/commits/ff4a2fcd795a104dc5ac956be64fe1f359450209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/google-cloud-python/compare/google-auth-oauthlib-v1.2.4...google-auth-oauthlib-v1.3.1

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-auth-oauthlib-v1.3.1/packages/google-auth-oauthlib/CHANGELOG.md
---
 .../google-auth-oauthlib/default.nix          | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
index 1ca91283765a..387595c64b57 100644
--- a/pkgs/development/python-modules/google-auth-oauthlib/default.nix
+++ b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
@@ -7,22 +7,24 @@
   google-auth,
   requests-oauthlib,
   click,
-  mock,
   pytestCheckHook,
+  gitUpdater,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "google-auth-oauthlib";
-  version = "1.2.4";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
-    repo = "google-auth-library-python-oauthlib";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-itnkKMHTpJNjMVvpXYq9V/ybaE/Ekt3uED1IoVebRcg=";
+    repo = "google-cloud-python";
+    tag = "google-auth-oauthlib-v${finalAttrs.version}";
+    hash = "sha256-lfB544cDaywiGTV0KlecU7oEl2Gbb4Ou8UCp+YjGtOA=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/packages/google-auth-oauthlib";
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -35,7 +37,6 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
-    mock
     pytestCheckHook
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
@@ -53,10 +54,14 @@ buildPythonPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = {
+    rev-prefix = "google-auth-oauthlib-v";
+  };
+
   meta = {
     description = "Google Authentication Library: oauthlib integration";
-    homepage = "https://github.com/GoogleCloudPlatform/google-auth-library-python-oauthlib";
-    changelog = "https://github.com/googleapis/google-auth-library-python-oauthlib/blob/v${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-auth-oauthlib";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${finalAttrs.src.tag}/packages/google-auth-oauthlib/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       sarahec
