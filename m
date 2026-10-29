From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libarchive-c: fix tests
Date: Thu, 29 Oct 2026 20:36:43 +0000
Message-ID: <580670.patch.4f888d6edc4b@nixpkgs.nixlore.dev>
In-Reply-To: <580670@nixpkgs.nixlore.dev>
References: <580670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580670/commits/4f888d6edc4b69540fc3068d6aa271763868195a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libarchive-c/default.nix        | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/libarchive-c/default.nix b/pkgs/development/python-modules/libarchive-c/default.nix
index 243b7b086786..581e3598edde 100644
--- a/pkgs/development/python-modules/libarchive-c/default.nix
+++ b/pkgs/development/python-modules/libarchive-c/default.nix
@@ -5,8 +5,6 @@
   fetchFromGitHub,
   fetchpatch,
   libarchive,
-  glibcLocales,
-  mock,
   pytestCheckHook,
   setuptools,
 }:
@@ -29,13 +27,19 @@ buildPythonPackage (finalAttrs: {
       url = "https://github.com/Changaco/python-libarchive-c/commit/e0e2a47b2403632642ee932dd56acd11e4a79efe.diff";
       hash = "sha256-C9eD4cGQOIdBYy4ytom49lA/Jaarj7LbSIgjxCk/H84=";
     })
+    # https://github.com/Changaco/python-libarchive-c/pull/145
+    (fetchpatch {
+      url = "https://github.com/Changaco/python-libarchive-c/commit/f38073cfb0147beeb951ee4fa8ef13b442837b65.patch";
+      hash = "sha256-QJD59oYSF1cY2h2GeczwkdVOLIqZF5CauBpmKYFDLCA=";
+    })
   ];
 
-  env.LC_ALL = "en_US.UTF-8";
-
   postPatch = ''
     substituteInPlace libarchive/ffi.py --replace-fail \
       "find_library('archive')" "'${libarchive.lib}/lib/libarchive${stdenv.hostPlatform.extensions.sharedLibrary}'"
+
+    substituteInPlace tests/test_entry.py \
+      --replace-fail "nlink=0 " ""
   '';
 
   build-system = [ setuptools ];
@@ -43,8 +47,6 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "libarchive" ];
 
   nativeCheckInputs = [
-    glibcLocales
-    mock
     pytestCheckHook
   ];
 
