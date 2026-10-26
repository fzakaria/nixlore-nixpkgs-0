From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chipsec: 1.13.20 -> 2.0.9
Date: Mon, 26 Oct 2026 21:42:18 +0000
Message-ID: <579402.patch.4dee7d68ebc7@nixpkgs.nixlore.dev>
In-Reply-To: <579402@nixpkgs.nixlore.dev>
References: <579402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579402/commits/4dee7d68ebc7bf63a70a704e00615cbf21df197e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chipsec/log-path.diff | 22 --------------------
 pkgs/by-name/ch/chipsec/package.nix   | 30 ++++++++++++---------------
 2 files changed, 13 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/ch/chipsec/log-path.diff

diff --git a/pkgs/by-name/ch/chipsec/log-path.diff b/pkgs/by-name/ch/chipsec/log-path.diff
deleted file mode 100644
index d91145c74fc7..000000000000
--- a/pkgs/by-name/ch/chipsec/log-path.diff
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/chipsec/library/logger.py b/chipsec/library/logger.py
-index dcba473..dd515a6 100644
---- a/chipsec/library/logger.py
-+++ b/chipsec/library/logger.py
-@@ -32,8 +32,6 @@ from time import localtime, strftime
- from typing import Tuple, Dict, List, Optional
- from enum import Enum
-
--dir_path = os.path.dirname(os.path.realpath(__file__))
--BASE_PATH = os.path.join(dir_path, os.pardir, os.pardir)
- LOGGER_NAME = 'CHIPSEC_LOGGER'
-
-
-@@ -158,7 +156,7 @@ class Logger:
-         self.mytime = localtime()
-         self.logfile = None
-         self.ALWAYS_FLUSH = False
--        self.LOG_PATH = os.path.join(BASE_PATH, "logs")
-+        self.LOG_PATH = "/tmp/chipsec"
-         self.logstream = logging.StreamHandler(sys.stdout)
-         self.chipsecLogger = logging.getLogger(LOGGER_NAME)
-         self.chipsecLogger.setLevel(logging.INFO)
diff --git a/pkgs/by-name/ch/chipsec/package.nix b/pkgs/by-name/ch/chipsec/package.nix
index 905d5208d363..9196cd8c199b 100644
--- a/pkgs/by-name/ch/chipsec/package.nix
+++ b/pkgs/by-name/ch/chipsec/package.nix
@@ -11,19 +11,22 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "chipsec";
-  version = "1.13.20";
+  version = "2.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chipsec";
     repo = "chipsec";
     tag = finalAttrs.version;
-    hash = "sha256-TSw/1NdPGefWXRMleXTeLWDgRw/m+luIQ0lF8UlgfLs=";
+    hash = "sha256-SynciTQU7kWzWu7wFN0oZ9mL7quUnPw6qc0FqUKd98g=";
   };
 
-  patches = [
-    ./log-path.diff
-  ];
+  postPatch = ''
+    substituteInPlace chipsec/library/logger.py \
+      --replace-fail "dir_path = os.path.dirname(os.path.realpath(__file__))" "" \
+      --replace-fail "BASE_PATH = os.path.join(dir_path, os.pardir, os.pardir)" "" \
+      --replace-fail 'self.LOG_PATH = os.path.join(BASE_PATH, "logs")' 'self.LOG_PATH = "/tmp/chipsec"'
+  '';
 
   env = lib.optionalAttrs withDriver {
     KSRC = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
@@ -37,10 +40,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ]
   ++ lib.optionals withDriver kernel.moduleBuildDependencies;
 
-  build-system = [ python3.pkgs.setuptools ];
-  dependencies = with python3.pkgs; [
-    brotli
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [ brotli ];
 
   # Marker file preventing driver from being built
   preBuild = lib.optionalString (!withDriver) ''
@@ -52,12 +54,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pytestCheckHook
   ];
 
-  # Otherwise chipsec tries and fails import "tpm_cmd"
-  postInstall = ''
-    cp -R chipsec/library/tpm $out/${python3.pkgs.python.sitePackages}/chipsec/library/tpm
-  ''
   # Allow the kernel module to be loaded manually
-  + lib.optionalString withDriver ''
+  postInstall = lib.optionalString withDriver ''
     pushd $out/${python3.pkgs.python.sitePackages}/chipsec/helper/linux/
       xz -k chipsec.ko
       install -Dm444 chipsec.ko.xz $out/lib/modules/${kernel.modDirVersion}/chipsec.ko.xz
@@ -65,9 +63,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     popd
   '';
 
-  pythonImportsCheck = [
-    "chipsec"
-  ];
+  pythonImportsCheck = [ "chipsec" ];
 
   meta = {
     description = "Platform Security Assessment Framework";
