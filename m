From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_009/100]_python3Packages.geojson:_3.2.0_=E2=86=92_3.3.0?=
Date: Mon, 22 Jun 2026 07:02:37 +0000
Message-ID: <534162.patch.a8c571232585@nixpkgs.nixlore.dev>
In-Reply-To: <534162@nixpkgs.nixlore.dev>
References: <534162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534162/commits/a8c57123258521907e65dddb89c439e9851476ac
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geojson/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
index f5883c7efff4..9646f9cfb421 100644
--- a/pkgs/development/python-modules/geojson/default.nix
+++ b/pkgs/development/python-modules/geojson/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchpatch,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -9,24 +8,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "geojson";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "geojson";
     tag = finalAttrs.version;
-    hash = "sha256-0p8FW9alcWCSdi66wanS/F9IgO714WIRQIXvg3f9op8=";
+    hash = "sha256-Gz+hiv0CxitE+upLsiln+H8TtWezpUDaPH80UM7VHTA=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "allow-install-python314";
-      url = "https://github.com/jazzband/geojson/commit/2584c0de5651bd694499449f9da5321b15597270.patch";
-      hash = "sha256-64LPEwC1qc83wF48878fH31CVFn2txTmSxxr0cnQbRg=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "geojson" ];
