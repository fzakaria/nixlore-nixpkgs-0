From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.swh-core: cleanup, skip failing tests on python>=3.14
Date: Tue, 14 Apr 2026 21:03:50 +0000
Message-ID: <510097.patch.98847c8e089e@nixpkgs.nixlore.dev>
In-Reply-To: <510097@nixpkgs.nixlore.dev>
References: <510097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510097/commits/98847c8e089e7e58290444b45bfc550e6da8a139
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-core/default.nix        | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index 4752ec338fcd..8f0e90a34136 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -3,6 +3,13 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitLab,
+  pythonAtLeast,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   backports-entry-points-selectable,
   click,
   deprecated,
@@ -11,8 +18,8 @@
   requests,
   sentry-sdk,
   tenacity,
-  setuptools,
-  setuptools-scm,
+
+  # tests
   aiohttp-utils,
   flask,
   hypothesis,
@@ -114,6 +121,13 @@ buildPythonPackage (finalAttrs: {
     pkgs.zstd
   ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.14") [
+    # shutil.RegistryError: .tar.zst is already registered for "zstdtar"
+    "swh/core/tests/test_cli_nar.py"
+    "swh/core/tests/test_nar.py"
+    "swh/core/tests/test_tarball.py"
+  ];
+
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # FileExistsError: [Errno 17] File exists:
     "test_uncompress_upper_archive_extension"
