From: "Gregory Warner" <gregory.warner@viasat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dlinfo: fix build on Darwin
Date: Wed, 29 Apr 2026 21:05:41 +0000
Message-ID: <514858.patch.18163b7c3377@nixpkgs.nixlore.dev>
In-Reply-To: <514858@nixpkgs.nixlore.dev>
References: <514858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514858/commits/18163b7c3377fedb0aad889aebfa884b1ee292d7
X-GitHub-Login: gdw2vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glibc test (dlinfo_glibc_test.py) asserts that resolved library paths
exist as files on disk.  On macOS since Big Sur, system libraries live in
a shared dyld cache and /usr/lib/lib*.dylib are no longer real files,
causing the assertion to fail.

Skip the glibc-specific test file on Darwin — the macOS mock test
(dlinfo_macosx_mock_test.py) already validates the Darwin codepath
correctly and handles the shared-cache case.

This unblocks the phonemizer → sentence-transformers build chain on
aarch64-darwin, which was previously unbuildable because dlinfo was
marked broken.
---
 pkgs/development/python-modules/dlinfo/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dlinfo/default.nix b/pkgs/development/python-modules/dlinfo/default.nix
index 1937f601ff22..29a9e8f9b15d 100644
--- a/pkgs/development/python-modules/dlinfo/default.nix
+++ b/pkgs/development/python-modules/dlinfo/default.nix
@@ -23,6 +23,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # The glibc test asserts that resolved library paths exist as files on
+  # disk.  On macOS since Big Sur, system libraries live in a shared dyld
+  # cache and /usr/lib/lib*.dylib are no longer real files, causing the
+  # assertion to fail.  The macOS-specific mock test still runs and covers
+  # the Darwin codepath.
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/dlinfo_glibc_test.py"
+  ];
+
   pythonImportsCheck = [ "dlinfo" ];
 
   meta = {
@@ -31,6 +40,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/fphammerle/python-dlinfo";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
