From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-hardened: 1.2.2 -> 1.3.0
Date: Wed, 15 Jul 2026 06:29:45 +0000
Message-ID: <542100.patch.d632c4d40029@nixpkgs.nixlore.dev>
In-Reply-To: <542100@nixpkgs.nixlore.dev>
References: <542100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542100/commits/d632c4d40029bf5f926271e6c6a001313195e117
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/saleor/requests-hardened/releases/tag/v1.3.0
Diff: https://github.com/saleor/requests-hardened/compare/v1.2.2...v1.3.0
---
 .../python-modules/requests-hardened/default.nix   | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/requests-hardened/default.nix b/pkgs/development/python-modules/requests-hardened/default.nix
index 45d6448958e7..dc3f933d42c5 100644
--- a/pkgs/development/python-modules/requests-hardened/default.nix
+++ b/pkgs/development/python-modules/requests-hardened/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  poetry-core,
+  uv-build,
   requests,
 
   pproxy,
@@ -12,19 +12,19 @@
   trustme,
   pytestCheckHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "requests-hardened";
-  version = "1.2.2";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "saleor";
     repo = "requests-hardened";
-    tag = "v${version}";
-    hash = "sha256-tvSS3z1fhQdcxvsj5vK//mr5xYeIrLl+6/gtnWsiETk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IYHP2p5dHH8l232VVOsC3boWJYyyMI7PCuVzAlRSAh0=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ uv-build ];
   dependencies = [ requests ];
 
   nativeCheckInputs = [
@@ -43,4 +43,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.ryand56 ];
   };
-}
+})
