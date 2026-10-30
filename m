From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pyflyby: 1.9.11 -> 1.11.3
Date: Fri, 30 Oct 2026 19:11:00 +0000
Message-ID: <581086.patch.8577850caa87@nixpkgs.nixlore.dev>
In-Reply-To: <581086@nixpkgs.nixlore.dev>
References: <581086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581086/commits/8577850caa871dbf4afb10b3e51d8f06d34c15bd
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyflyby/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
index ddf9cd72107a..a1879cf6eafd 100644
--- a/pkgs/by-name/py/pyflyby/package.nix
+++ b/pkgs/by-name/py/pyflyby/package.nix
@@ -2,11 +2,12 @@
   python3Packages,
   fetchFromGitHub,
   lib,
+  pkg-config,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyflyby";
-  version = "1.9.11";
+  version = "1.11.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -14,20 +15,23 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "deshaw";
     repo = "pyflyby";
     tag = finalAttrs.version;
-    hash = "sha256-BBFLkojG0MeJ8Bj8cc10x/rUITqb4/UbLB+FQIVpYrw=";
+    hash = "sha256-Jv3QVLJV7Uio674DRcB1sbDHsUy0y/MG7dd+L1gmFSc=";
   };
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   build-system = with python3Packages; [
-    setuptools
-    wheel
+    meson-python
+    pybind11
+    setuptools-scm
   ];
 
   dependencies = with python3Packages; [
     black
-    ipython
-    isort
-    six
-    toml
+    prompt-toolkit
+    platformdirs
   ];
 
   pythonImportsCheck = [ "pyflyby" ];
