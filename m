From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rawpy: 0.27.0 -> 0.27.1
Date: Tue, 01 Sep 2026 14:18:52 +0000
Message-ID: <558819.patch.65de28124614@nixpkgs.nixlore.dev>
In-Reply-To: <558819@nixpkgs.nixlore.dev>
References: <558819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558819/commits/65de28124614daec80e7c0b54516443d8393a162
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rawpy/default.nix           | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/rawpy/default.nix b/pkgs/development/python-modules/rawpy/default.nix
index 6a9c7a1a2fd1..ea694eb93ccf 100644
--- a/pkgs/development/python-modules/rawpy/default.nix
+++ b/pkgs/development/python-modules/rawpy/default.nix
@@ -24,16 +24,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rawpy";
-  version = "0.27.0";
+  version = "0.27.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "letmaik";
     repo = "rawpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zM6S1oCOy6AWpaGgdgAqOUGW3rQ0Q9CxKMJoQTJPJIA=";
+    hash = "sha256-wEs9IUyG4oQP0OhVPi7+YRR6LmcHHALQOKdoF1d9YNM=";
   };
 
+  # cmake is only needed to build libraw when `RAWPY_USE_SYSTEM_LIBRAW` is disabled
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"cmake",' ""
+  '';
+
   build-system = [
     cython
     numpy
@@ -56,12 +63,6 @@ buildPythonPackage (finalAttrs: {
     RAWPY_USE_SYSTEM_LIBRAW = 1;
   };
 
-  # cmake is only needed to build libraw when `RAWPY_USE_SYSTEM_LIBRAW` is disabled
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"cmake",' ""
-  '';
-
   pythonImportsCheck = [
     "rawpy"
     "rawpy._rawpy"
@@ -88,6 +89,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "RAW image processing for Python, a wrapper for libraw";
     homepage = "https://github.com/letmaik/rawpy";
+    changelog = "https://github.com/letmaik/rawpy/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       lgpl21Only
       mit
