From: =?utf-8?q?Gabriel_Fr=C3=B3es_Franco?= <gffranco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.desktop-entry-lib: 3.1 -> 5.0
Date: Thu, 26 Nov 2026 00:02:32 +0000
Message-ID: <593350.patch.ce7e7e2aea0d@nixpkgs.nixlore.dev>
In-Reply-To: <593350@nixpkgs.nixlore.dev>
References: <593350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593350/commits/ce7e7e2aea0dd7a6ac7be55952001e1c1390e722
X-GitHub-Login: gffranco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/JakobDev/desktop-entry-lib/releases/tag/5.0

Assisted-by: OpenCode (DeepSeek-V4.1-Flash-1017)
---
 .../desktop-entry-lib/default.nix             | 33 ++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/desktop-entry-lib/default.nix b/pkgs/development/python-modules/desktop-entry-lib/default.nix
index 17f3a3cae32a..70084e9fb456 100644
--- a/pkgs/development/python-modules/desktop-entry-lib/default.nix
+++ b/pkgs/development/python-modules/desktop-entry-lib/default.nix
@@ -4,11 +4,14 @@
   pytestCheckHook,
   fetchFromCodeberg,
   setuptools,
+  jeepney,
+  pyfakefs,
+  pytest-cov,
 }:
 
 buildPythonPackage rec {
   pname = "desktop-entry-lib";
-  version = "3.1";
+  version = "5.0";
   pyproject = true;
 
   # We could use fetchPypi, but then the tests won't run
@@ -16,11 +19,33 @@ buildPythonPackage rec {
     owner = "JakobDev";
     repo = "desktop-entry-lib";
     rev = version;
-    hash = "sha256-+c+FuLv88wc4yVw3iyFFtfbocnWzTCIe2DS0SWoj+VI=";
+    hash = "sha256-RRob8VFqx/UZrf/dIm9c+mfJm9VK0XCPdvdUnTEm2DQ=";
   };
 
-  nativeBuildInputs = [ setuptools ];
-  nativeCheckInputs = [ pytestCheckHook ];
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    jeepney
+    pyfakefs
+    pytest-cov
+  ];
+
+  # pytest 9 has subtests built in; the 5.0 tests still use the
+  # pytest-subtests module, which no longer exists in nixpkgs.
+  postPatch = ''
+    substituteInPlace tests/test_action.py tests/test_collection.py tests/test_entry.py tests/test_portal.py \
+      --replace-fail 'import pytest_subtests' "" \
+      --replace-fail 'pytest_subtests.SubTests' 'pytest.Subtests'
+  '';
+
+  # pyfakefs interferes with pytest's output capture on Python 3.14, and
+  # coverage cannot write its SQLite file inside pyfakefs' fake filesystem.
+  pytestFlags = [
+    "--capture=no"
+    "--no-cov"
+  ];
+
   pythonImportsCheck = [ "desktop_entry_lib" ];
 
   meta = {
