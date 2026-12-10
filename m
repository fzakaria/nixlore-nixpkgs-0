From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linearmodels: 7.0 -> 7.1
Date: Thu, 10 Dec 2026 16:25:07 +0000
Message-ID: <600401.patch.4d8e823d855a@nixpkgs.nixlore.dev>
In-Reply-To: <600401@nixpkgs.nixlore.dev>
References: <600401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600401/commits/4d8e823d855a30dd7b734b890b0a9066ad233ba3
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/linearmodels/default.nix         | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linearmodels/default.nix b/pkgs/development/python-modules/linearmodels/default.nix
index 5e5bceb6daf8..532ca36e097f 100644
--- a/pkgs/development/python-modules/linearmodels/default.nix
+++ b/pkgs/development/python-modules/linearmodels/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   cython,
@@ -24,16 +25,24 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "linearmodels";
-  version = "7.0";
+  version = "7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bashtage";
     repo = "linearmodels";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/unFszNGaEPsoXDtaS3tsLnsX4A6e7Y88O8pDrf4nKc=";
+    hash = "sha256-j+W1AHiIX8qTvtGoms8UPBkcniarlTLNACksnlIc7b8=";
   };
 
+  patches = [
+    # Fix: Fit random effects with two zero variance components
+    (fetchpatch {
+      url = "https://github.com/bashtage/linearmodels/commit/7e16f18d4fbcde4fbeca82fd093525a116802fe4.patch";
+      hash = "sha256-Dj0rRlZFeUOlQSAlNYJAruIS+GvHzT6G/4lXZ8TltrY=";
+    })
+  ];
+
   # tries to execute linearmodels/_build/git_version.py at build time
   # which would require keeping the .git tree
   env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
