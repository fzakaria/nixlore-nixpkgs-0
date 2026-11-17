From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-git-versioning: fix flaky SHA assertion in test
Date: Tue, 17 Nov 2026 23:41:28 +0000
Message-ID: <589686.patch.4d62dffd9ee6@nixpkgs.nixlore.dev>
In-Reply-To: <589686@nixpkgs.nixlore.dev>
References: <589686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589686/commits/4d62dffd9ee67a04234c914e07aeaff29372be7f
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aims to fix Hydra build failures for a package that has 18 consumers:
https://hydra.nixos.org/build/353983669

The scikit-build metadata integration test asserts that the rendered version
contains exactly eight hexadecimal characters for {sha}. PEP 440 normalizes
numeric local version segments by stripping leading zeroes, so a commit SHA
such as 07243313 is rendered as 7243313 and the test fails spuriously.

Compare against the normalized short SHA instead. Other SHA-dependent
integration tests in this package already work around the same behavior by
rerunning, but a deterministic assertion is preferable.

Verified by reproducing with a commit whose short SHA is 09785605.

Assisted-by: DeepSeek 4.1 Flash on Neuralwatt
---
 .../setuptools-git-versioning/default.nix     |  2 +
 .../fix-flaky-dev-template-test.patch         | 39 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/setuptools-git-versioning/fix-flaky-dev-template-test.patch

diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index abadfc304d10..5b36bac1d40a 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
+  patches = [ ./fix-flaky-dev-template-test.patch ];
+
   build-system = [
     packaging
     setuptools
diff --git a/pkgs/development/python-modules/setuptools-git-versioning/fix-flaky-dev-template-test.patch b/pkgs/development/python-modules/setuptools-git-versioning/fix-flaky-dev-template-test.patch
new file mode 100644
index 000000000000..fe5e98bf53fe
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools-git-versioning/fix-flaky-dev-template-test.patch
@@ -0,0 +1,39 @@
+PEP 440 strips leading zeroes from numeric local version segments, so a short
+SHA such as 07243313 is rendered as 7243313.  The fixed-length regexp in this
+test therefore fails whenever the generated commit hash starts with zero.
+
+Compare against the normalized short SHA instead, which keeps the assertion
+deterministic while still checking that the dev template is used.
+
+--- a/tests/test_integration/test_scikit_build_metadata.py
++++ b/tests/test_integration/test_scikit_build_metadata.py
+@@ -1,15 +1,15 @@
+ from __future__ import annotations
+ 
+-import re
+ import sys
+ import textwrap
+ from typing import TYPE_CHECKING, Any
+ 
+ import pytest
+ import tomli_w
++from packaging.version import Version
+ 
+ from setuptools_git_versioning import scikit_metadata as metadata
+-from tests.lib.util import create_file, create_tag, execute
++from tests.lib.util import create_file, create_tag, execute, get_sha
+ 
+ if TYPE_CHECKING:
+     from pathlib import Path
+@@ -47,7 +47,10 @@
+     monkeypatch.chdir(repo)
+ 
+     result = metadata.dynamic_metadata("version")
+-    assert re.fullmatch(r"1\.2\.3\.post1\+git\.[0-9a-f]{8}", result), result
++    # PEP 440 strips leading zeroes from numeric local version segments, so
++    # compare against the normalized short SHA instead of a fixed length.
++    expected = Version(f"1.2.3.post1+git.{get_sha(repo)}")
++    assert Version(result) == expected, result
+ 
+ 
+ def test_reads_project_name_from_pyproject(repo, monkeypatch):
