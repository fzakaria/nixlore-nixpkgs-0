From: "Stas Lyakhov" <nix@lyakhovs.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipsec: 1.13.20 -> 2.0.8
Date: Wed, 22 Apr 2026 03:31:40 +0000
Message-ID: <512244.patch.bd2d51b526bd@nixpkgs.nixlore.dev>
In-Reply-To: <512244@nixpkgs.nixlore.dev>
References: <512244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512244/commits/bd2d51b526bd0c6f0e5b6a294f9ae229b9aca775
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This transitions chipsec to chipsec2.

Since chipsec1 is no longer supported by the chipsec team and will not
be getting new releases, it no longer makes sense to try to preserve it.

References:
- https://github.com/chipsec/chipsec/blob/main/README.md
- https://github.com/chipsec/chipsec/pull/2844#issuecomment-5286498006
---
 pkgs/by-name/ch/chipsec/log-path.diff         | 22 -------------------
 pkgs/by-name/ch/chipsec/package.nix           | 15 ++++++-------
 pkgs/by-name/ch/chipsec/patches/log-path.diff | 22 +++++++++++++++++++
 3 files changed, 29 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/ch/chipsec/log-path.diff
 create mode 100644 pkgs/by-name/ch/chipsec/patches/log-path.diff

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
index fbfbdfbf1a6f..1e3c61f3d7cb 100644
--- a/pkgs/by-name/ch/chipsec/package.nix
+++ b/pkgs/by-name/ch/chipsec/package.nix
@@ -10,19 +10,22 @@
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "chipsec";
-  version = "1.13.20";
+  version = "2.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chipsec";
     repo = "chipsec";
     tag = finalAttrs.version;
-    hash = "sha256-TSw/1NdPGefWXRMleXTeLWDgRw/m+luIQ0lF8UlgfLs=";
+    hash = "sha256-wIaQ+yApnhTCNmZNpBKMV22NpXsxFuptzc1KsWBzsZY=";
   };
 
   patches = [
-    ./log-path.diff
+    # Prevent chipsec from trying to write to the nix store
+    ./patches/log-path.diff
   ];
 
   env = lib.optionalAttrs withDriver {
@@ -52,12 +55,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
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
diff --git a/pkgs/by-name/ch/chipsec/patches/log-path.diff b/pkgs/by-name/ch/chipsec/patches/log-path.diff
new file mode 100644
index 000000000000..a786992e9d35
--- /dev/null
+++ b/pkgs/by-name/ch/chipsec/patches/log-path.diff
@@ -0,0 +1,22 @@
+diff --git a/chipsec/library/logger.py b/chipsec/library/logger.py
+index c394c9ca..4dd0e3df 100644
+--- a/chipsec/library/logger.py
++++ b/chipsec/library/logger.py
+@@ -32,8 +32,6 @@ from datetime import datetime
+ from typing import Tuple, Dict, List, Optional
+ from enum import Enum
+ 
+-dir_path = os.path.dirname(os.path.realpath(__file__))
+-BASE_PATH = os.path.join(dir_path, os.pardir, os.pardir)
+ LOGGER_NAME = 'CHIPSEC_LOGGER'
+ 
+ 
+@@ -175,7 +173,7 @@ class Logger:
+         """The Constructor."""
+         self.logfile = None
+         self.ALWAYS_FLUSH = False
+-        self.LOG_PATH = os.path.join(BASE_PATH, "logs")
++        self.LOG_PATH = "/tmp/chipsec"
+         self.logstream = SafeStreamHandler(sys.stdout)
+         self.chipsecLogger = logging.getLogger(LOGGER_NAME)
+         self.chipsecLogger.setLevel(logging.INFO)
