From: "Gregory Warner" <gregory.warner@viasat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dlinfo: fix build on Darwin
Date: Wed, 29 Apr 2026 20:58:00 +0000
Message-ID: <514853.patch.2c502a9d94b6@nixpkgs.nixlore.dev>
In-Reply-To: <514853@nixpkgs.nixlore.dev>
References: <514853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514853/commits/2c502a9d94b63ac627d23e40e3e2d3b186d50e48
X-GitHub-Login: gdw2vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glibc test (dlinfo_glibc_test.py) asserts that resolved library paths
exist as files on disk.  On macOS since Big Sur, system libraries live in a
shared cache and /usr/lib/lib*.dylib are no longer real files, causing the
assertion to fail.

Skip the glibc-specific test file on Darwin — the macOS mock test
(dlinfo_macosx_mock_test.py) already validates the Darwin codepath
correctly and handles the shared-cache case.

This unblocks the phonemizer → sentence-transformers build chain on
aarch64-darwin, which was previously unbuildable because dlinfo was
marked broken.
---
 .../python-modules/dlinfo/default.nix         | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/dlinfo/default.nix b/pkgs/development/python-modules/dlinfo/default.nix
index bb9c849592dd..ff474d738090 100644
--- a/pkgs/development/python-modules/dlinfo/default.nix
+++ b/pkgs/development/python-modules/dlinfo/default.nix
@@ -2,33 +2,42 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools-scm,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "dlinfo";
-  version = "1.2.1";
+  version = "2.0.0";
+  pyproject = true;
 
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "5f6f43b47f3aa5fe12bd347cf536dc8fca6068c61a0a260e408bec7f6eb4bd38";
+  src = fetchFromGitHub {
+    owner = "fphammerle";
+    repo = "python-dlinfo";
+    tag = "v${version}";
+    hash = "sha256-W9WfXU5eIMQQImzRgTJS0KL4IZfRtLrK8TYmdEc0VLI=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # The glibc test asserts that resolved library paths exist on disk, which
+  # fails on macOS where system libraries live in a shared cache since Big
+  # Sur and /usr/lib/lib*.dylib are no longer real files.  The macOS mock
+  # test (dlinfo_macosx_mock_test.py) already handles this case correctly.
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/dlinfo_glibc_test.py"
+  ];
+
   pythonImportsCheck = [ "dlinfo" ];
 
   meta = {
+    changelog = "https://github.com/fphammerle/python-dlinfo/blob/${src.tag}/CHANGELOG.md";
     description = "Python wrapper for libc's dlinfo and dyld_find on Mac";
-    homepage = "https://github.com/cloudflightio/python-dlinfo";
+    homepage = "https://github.com/fphammerle/python-dlinfo";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
-    broken = stdenv.isDarwin;
   };
 }
