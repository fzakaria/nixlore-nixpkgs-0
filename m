From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-crontab: 3.3.0 -> 3.4.0
Date: Sun, 30 Aug 2026 19:38:30 +0000
Message-ID: <558145.patch.f5d95d7705a0@nixpkgs.nixlore.dev>
In-Reply-To: <558145@nixpkgs.nixlore.dev>
References: <558145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558145/commits/f5d95d7705a052ae0e096ce2b06a539f77248de3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/doctormo/python-crontab/-/compare/v3.3.0...v3.4.0
---
 .../python-modules/python-crontab/default.nix         | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-crontab/default.nix b/pkgs/development/python-modules/python-crontab/default.nix
index 1c166f925e0b..162d6a544454 100644
--- a/pkgs/development/python-modules/python-crontab/default.nix
+++ b/pkgs/development/python-modules/python-crontab/default.nix
@@ -2,14 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
-  python-dateutil,
   pytestCheckHook,
+  python-dateutil,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-crontab";
-  version = "3.3.0";
+  version = "3.4.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,9 +18,14 @@ buildPythonPackage (finalAttrs: {
     owner = "doctormo";
     repo = "python-crontab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eJXtvTRwokbewWrTArHJ2FXGDLvlkGA/5ZZR01koMW8=";
+    hash = "sha256-MVQNZDCEsX8cjDQQviTfwOarul8+CkdCvWfJMc5Sbq0=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "= '3.3.0'," "= '${finalAttrs.version}',"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ python-dateutil ];
