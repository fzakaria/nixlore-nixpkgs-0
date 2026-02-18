From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backblaze-b2: 4.4.2 -> 4.5.1
Date: Wed, 18 Feb 2026 02:23:23 +0000
Message-ID: <491580.patch.462fde499615@nixpkgs.nixlore.dev>
In-Reply-To: <491580@nixpkgs.nixlore.dev>
References: <491580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491580/commits/462fde49961574ca4d4eb49d050d52d67e3268fb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Backblaze/B2_Command_Line_Tool/blob/v4.5.1/CHANGELOG.md
---
 .../0001-fix-error-with-pytest-4.0.patch      | 40 +++++++++++++++++++
 pkgs/by-name/ba/backblaze-b2/package.nix      |  6 ++-
 2 files changed, 44 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ba/backblaze-b2/0001-fix-error-with-pytest-4.0.patch

diff --git a/pkgs/by-name/ba/backblaze-b2/0001-fix-error-with-pytest-4.0.patch b/pkgs/by-name/ba/backblaze-b2/0001-fix-error-with-pytest-4.0.patch
new file mode 100644
index 000000000000..7a1a44954fbe
--- /dev/null
+++ b/pkgs/by-name/ba/backblaze-b2/0001-fix-error-with-pytest-4.0.patch
@@ -0,0 +1,40 @@
+From 898cfcc19af66f5a9273cd04b43cf76ae9ec6da9 Mon Sep 17 00:00:00 2001
+From: Michael Daniels <mdaniels5757@gmail.com>
+Date: Tue, 17 Feb 2026 21:17:33 -0500
+Subject: [PATCH] fix error with pytest 4.0
+
+https://docs.pytest.org/en/stable/deprecations.html#pytest-plugins-in-non-top-level-conftest-files
+---
+ test/conftest.py             | 1 +
+ test/integration/conftest.py | 3 ---
+ 2 files changed, 1 insertion(+), 3 deletions(-)
+
+diff --git a/test/conftest.py b/test/conftest.py
+index 8f0629b..53f3e32 100644
+--- a/test/conftest.py
++++ b/test/conftest.py
+@@ -12,6 +12,7 @@ import sys
+ 
+ import pytest
+ 
++pytest_plugins = ['b2sdk.v3.testing']
+ 
+ @pytest.hookimpl
+ def pytest_configure(config):
+diff --git a/test/integration/conftest.py b/test/integration/conftest.py
+index 1a7226d..035a2be 100755
+--- a/test/integration/conftest.py
++++ b/test/integration/conftest.py
+@@ -47,9 +47,6 @@ ROOT_PATH = pathlib.Path(__file__).parent.parent.parent
+ GENERAL_BUCKET_NAME_PREFIX = 'clitst'
+ 
+ 
+-pytest_plugins = ['b2sdk.v3.testing']
+-
+-
+ @pytest.fixture(scope='session', autouse=True)
+ def summary_notes(request, worker_id):
+     capmanager = request.config.pluginmanager.getplugin('capturemanager')
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
index 8d2ff950131f..7feab2059fbd 100644
--- a/pkgs/by-name/ba/backblaze-b2/package.nix
+++ b/pkgs/by-name/ba/backblaze-b2/package.nix
@@ -11,16 +11,18 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "backblaze-b2";
-  version = "4.4.2";
+  version = "4.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Backblaze";
     repo = "B2_Command_Line_Tool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ut1e/A36Tp4pgwZx+S8nYmjg3k/2CmRpdUfz3iOXTz0=";
+    hash = "sha256-0BF4+L47Cx7GNGeNm8nJkEfTLYb6jLxSH3WE+h9B6zA=";
   };
 
+  patches = [ ./0001-fix-error-with-pytest-4.0.patch ];
+
   nativeBuildInputs = with python3Packages; [
     installShellFiles
     argcomplete
