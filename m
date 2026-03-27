From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hatch: disable failing tests
Date: Fri, 27 Mar 2026 21:07:29 +0000
Message-ID: <504225.patch.f4c1db4b5039@nixpkgs.nixlore.dev>
In-Reply-To: <504225@nixpkgs.nixlore.dev>
References: <504225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504225/commits/f4c1db4b5039602e9aaa47638c58daa9f742161b
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable tests broken by newer Rich (table title centering) and
packaging (version scheme handling).
---
 pkgs/by-name/ha/hatch/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
index 760dd4f3d3e9..02e045bf6beb 100644
--- a/pkgs/by-name/ha/hatch/package.nix
+++ b/pkgs/by-name/ha/hatch/package.nix
@@ -108,6 +108,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # https://github.com/pypa/hatch/issues/2006
     "test_project_location_basic_set_first_project"
     "test_project_location_complex_set_first_project"
+
+    # TypeError: 'int' object is not subscriptable with newer packaging
+    "test_begin"
+    "test_continue"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # This test assumes it is running on macOS with a system shell on the PATH.
@@ -155,6 +159,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
     "tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
     "tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
+
+    # Table title centering changed in newer Rich
+    "tests/cli/dep/show/test_table.py"
+    "tests/cli/env/test_show.py"
+    "tests/cli/python/test_show.py"
+
+    # Version scheme failures with newer packaging
+    "tests/backend/version/scheme/test_standard.py::TestWithEpoch::test_correct[minor,dev-1!0.1.0.dev0]"
+    "tests/backend/version/scheme/test_standard.py::TestMultiple::test_correct[minor,dev-0.1.0.dev0]"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: assert [call('test h...2p32/bin/sh')] == [call('test h..., shell=True)]
