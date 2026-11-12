From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.librosa: 1.0.0 -> 1.0.1
Date: Thu, 12 Nov 2026 23:55:01 +0000
Message-ID: <587429.patch.ad2348481769@nixpkgs.nixlore.dev>
In-Reply-To: <587429@nixpkgs.nixlore.dev>
References: <587429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587429/commits/ad23484817694437b99f1539390db0db2e31fdfc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/librosa/librosa/compare/1.0.0...1.0.1

Changelog: https://github.com/librosa/librosa/releases/tag/1.0.1
---
 pkgs/development/python-modules/librosa/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 05c9f69243b2..28cc809d6aec 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -33,7 +33,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "librosa";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     repo = "librosa";
     tag = finalAttrs.version;
     fetchSubmodules = true; # for test data
-    hash = "sha256-+RjGbnAP0rYjRe/QVwKsCUIhRZM8DzY1JnmoJvDagwM=";
+    hash = "sha256-A3Pc33UMegFFe30H3J35+t5yKoVRGRV74VoWVUBDmy0=";
   };
 
   build-system = [ setuptools ];
@@ -76,11 +76,6 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.display;
 
-  # Prevents 'Fatal Python error: Aborted' on darwin during checkPhase
-  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export MPLBACKEND="Agg"
-  '';
-
   disabledTests = [
     # requires network access
     "test_cite_badversion"
