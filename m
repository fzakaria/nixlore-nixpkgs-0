From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.solidpython2: skip example 18 with missing reference fixture
Date: Sat, 23 May 2026 13:55:49 +0000
Message-ID: <523370.patch.e60c75c0048e@nixpkgs.nixlore.dev>
In-Reply-To: <523370@nixpkgs.nixlore.dev>
References: <523370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523370/commits/e60c75c0048eb389274615105c91ddefbeb76bf0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/solidpython2/difftool_tests.patch  | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/solidpython2/difftool_tests.patch b/pkgs/development/python-modules/solidpython2/difftool_tests.patch
index a5c950a9fc03..8a9d798d6372 100644
--- a/pkgs/development/python-modules/solidpython2/difftool_tests.patch
+++ b/pkgs/development/python-modules/solidpython2/difftool_tests.patch
@@ -2,7 +2,16 @@ diff --git a/tests/examples_test.py b/tests/examples_test.py
 index 77204fd..9784389 100644
 --- a/tests/examples_test.py
 +++ b/tests/examples_test.py
-@@ -48,14 +48,19 @@ class ExamplesTest(unittest.TestCase):
+@@ -41,6 +41,8 @@ class ExamplesTest(unittest.TestCase):
+                 continue
+             if f.stem.endswith(".x"):
+                 continue
++            if f.stem.startswith("18-"):
++                continue
+
+             test_scad_file = root / "tests" / "examples_scad" \
+                              / f.with_suffix('.scad').name
+@@ -48,14 +50,19 @@ class ExamplesTest(unittest.TestCase):
              subprocess.check_call(["python3", f.as_posix()])
              # copy generated scad file to examples_scad/
              copyWithRelativeIncludes(f.with_suffix(".scad"), test_scad_file)
