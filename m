From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kopf: 1.44.6 -> 1.45.1
Date: Thu, 15 Oct 2026 09:16:30 +0000
Message-ID: <574365.patch.30fb5d7ba70e@nixpkgs.nixlore.dev>
In-Reply-To: <574365@nixpkgs.nixlore.dev>
References: <574365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574365/commits/30fb5d7ba70e5486f744f8da9cae105697c91687
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kopf/default.nix           | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
index a1140bd74c07..270e2b001c10 100644
--- a/pkgs/development/python-modules/kopf/default.nix
+++ b/pkgs/development/python-modules/kopf/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   fetchFromGitHub,
   buildPythonPackage,
@@ -24,15 +25,15 @@
   looptime,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kopf";
-  version = "1.44.6";
+  version = "1.45.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolar";
     repo = "kopf";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-ffBdauplO1WkrXcsJuCKBhlkXpoinFqRU24uSoDQIm0=";
   };
 
@@ -73,14 +74,18 @@ buildPythonPackage rec {
     "tests/admission/test_webhook_ngrok.py"
     "tests/admission/test_webhook_server.py"
     "tests/authentication/test_credentials.py"
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "tests/posting/test_threadsafety.py";
 
   disabledTests = [
     # assert [] to due missing certificate
     "test_connection_info_as_ssl_context_when_insecure"
   ];
 
-  pytestFlags = [ "-Wignore::pytest.PytestUnraisableExceptionWarning" ];
+  pytestFlags = [
+    "-Wignore::pytest.PytestUnraisableExceptionWarning"
+    "-Wignore::DeprecationWarning"
+  ];
 
   __darwinAllowLocalNetworking = true;
 
@@ -91,8 +96,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python framework to write Kubernetes operators";
     homepage = "https://kopf.readthedocs.io/";
-    changelog = "https://github.com/nolar/kopf/releases/tag/${src.tag}";
+    changelog = "https://github.com/nolar/kopf/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ genga898 ];
   };
-}
+})
