From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.prowlpy: 1.1.5 -> 2.0.0
Date: Sun, 10 May 2026 23:16:06 +0000
Message-ID: <518879.patch.2a4bd74d94cb@nixpkgs.nixlore.dev>
In-Reply-To: <518879@nixpkgs.nixlore.dev>
References: <518879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518879/commits/2a4bd74d94cb1dc763adb3d47b63fee7b08a5eb1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OMEGARAZER/prowlpy/compare/v1.1.5...v2.0.0

Changelog: https://github.com/OMEGARAZER/prowlpy/blob/v2.0.0/CHANGELOG.md
---
 .../python-modules/prowlpy/default.nix        | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/prowlpy/default.nix b/pkgs/development/python-modules/prowlpy/default.nix
index 55a6e19b6797..c4cd08413856 100644
--- a/pkgs/development/python-modules/prowlpy/default.nix
+++ b/pkgs/development/python-modules/prowlpy/default.nix
@@ -1,42 +1,42 @@
 {
   buildPythonPackage,
-  click,
+  cacert,
   fetchFromGitHub,
-  httpx,
   lib,
   loguru,
+  pyreqwest,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
   respx,
   setuptools,
+  typer,
   xmltodict,
 }:
 
 buildPythonPackage rec {
   pname = "prowlpy";
-  version = "1.1.5";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OMEGARAZER";
     repo = "prowlpy";
     tag = "v${version}";
-    hash = "sha256-psXq858y5wsDU5GqGOzVFmYBSZvfuYXzOTZ20mx8PMw=";
+    hash = "sha256-S+hhZndOb5O9okrrnXGt7D0N4VRIThbMN1LYVPGzFy8=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    httpx
+    pyreqwest
     xmltodict
-  ]
-  ++ httpx.optional-dependencies.http2;
+  ];
 
   optional-dependencies = {
     cli = [
-      click
       loguru
+      typer
     ];
   };
 
@@ -50,6 +50,12 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  preCheck = ''
+    # Without this pyreqwest fails with
+    #     unexpected error: No CA certificates were loaded from the system
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
   # tests fail without this
   pytestFlags = [ "-v" ];
 
