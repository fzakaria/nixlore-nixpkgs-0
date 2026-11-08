From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: 0.101.0 -> 0.103.0
Date: Sun, 08 Nov 2026 23:16:37 +0000
Message-ID: <585171.patch.73488028ff44@nixpkgs.nixlore.dev>
In-Reply-To: <585171@nixpkgs.nixlore.dev>
References: <585171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585171/commits/73488028ff444c46626b1d28476d2de562a2747c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fromager/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 75b89555f9ac..46545ba24559 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -1,20 +1,21 @@
 {
   lib,
   fetchFromGitHub,
+  gitMinimal,
   python3Packages,
   writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fromager";
-  version = "0.101.0";
+  version = "0.103.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "fromager";
     tag = finalAttrs.version;
-    hash = "sha256-3zDHBVwjPCwqGFuwXw6+l1tZH4aguoVuwh8O7HuZG2M=";
+    hash = "sha256-0errYzOdvjMDiSU9XF2n6fVIBheH3YIafihEyifJ4Ao=";
   };
 
   build-system = with python3Packages; [
@@ -46,7 +47,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = with python3Packages; [
+    gitMinimal
     pytestCheckHook
+    pytest-socket
     pytest-xdist
     requests-mock
     spdx-tools
@@ -55,11 +58,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # Bootstrap tests leave resolver cache warm-up requests unmocked. Avoid
-  # HTTP retry backoffs when those requests fail in the sandbox.
-  # Remove after https://github.com/python-wheel-build/fromager/pull/1362
-  env.FROMAGER_HTTP_RETRIES = 0;
-
   pythonImportsCheck = [
     "fromager"
   ];
