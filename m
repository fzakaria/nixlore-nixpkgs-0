From: "Stas Lyakhov" <nix@lyakhovs.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chipsec: migrate package to pkgs/by-name
Date: Wed, 21 Jan 2026 16:39:03 +0000
Message-ID: <482343.patch.42fbcc277f39@nixpkgs.nixlore.dev>
In-Reply-To: <482343@nixpkgs.nixlore.dev>
References: <482343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482343/commits/42fbcc277f39a64e53a8bd2cad9c429f5a8d58d8
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chipsec/log-path.diff     | 22 ++++++
 pkgs/by-name/ch/chipsec/package.nix       | 91 +++++++++++++++++++++++
 pkgs/tools/security/chipsec/default.nix   | 91 -----------------------
 pkgs/tools/security/chipsec/log-path.diff | 22 ------
 pkgs/top-level/all-packages.nix           |  5 --
 pkgs/top-level/linux-kernels.nix          |  2 +-
 6 files changed, 114 insertions(+), 119 deletions(-)
 create mode 100644 pkgs/by-name/ch/chipsec/log-path.diff
 create mode 100644 pkgs/by-name/ch/chipsec/package.nix
 delete mode 100644 pkgs/tools/security/chipsec/default.nix
 delete mode 100644 pkgs/tools/security/chipsec/log-path.diff

diff --git a/pkgs/by-name/ch/chipsec/log-path.diff b/pkgs/by-name/ch/chipsec/log-path.diff
new file mode 100644
index 000000000000..d91145c74fc7
--- /dev/null
+++ b/pkgs/by-name/ch/chipsec/log-path.diff
@@ -0,0 +1,22 @@
+diff --git a/chipsec/library/logger.py b/chipsec/library/logger.py
+index dcba473..dd515a6 100644
+--- a/chipsec/library/logger.py
++++ b/chipsec/library/logger.py
+@@ -32,8 +32,6 @@ from time import localtime, strftime
+ from typing import Tuple, Dict, List, Optional
+ from enum import Enum
+
+-dir_path = os.path.dirname(os.path.realpath(__file__))
+-BASE_PATH = os.path.join(dir_path, os.pardir, os.pardir)
+ LOGGER_NAME = 'CHIPSEC_LOGGER'
+
+
+@@ -158,7 +156,7 @@ class Logger:
+         self.mytime = localtime()
+         self.logfile = None
+         self.ALWAYS_FLUSH = False
+-        self.LOG_PATH = os.path.join(BASE_PATH, "logs")
++        self.LOG_PATH = "/tmp/chipsec"
+         self.logstream = logging.StreamHandler(sys.stdout)
+         self.chipsecLogger = logging.getLogger(LOGGER_NAME)
+         self.chipsecLogger.setLevel(logging.INFO)
diff --git a/pkgs/by-name/ch/chipsec/package.nix b/pkgs/by-name/ch/chipsec/package.nix
new file mode 100644
index 000000000000..d5e53541d06f
--- /dev/null
+++ b/pkgs/by-name/ch/chipsec/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel ? null,
+  elfutils,
+  nasm,
+  python3,
+  withDriver ? false,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "chipsec";
+  version = "1.13.17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chipsec";
+    repo = "chipsec";
+    tag = version;
+    hash = "sha256-8QiFIk9bq/yX26jw9aOd6wtt+WDUwfLBUVD5hL30RKE=";
+  };
+
+  patches = [
+    ./log-path.diff
+  ];
+
+  KSRC = lib.optionalString withDriver "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+
+  nativeBuildInputs = [
+    nasm
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform elfutils) [
+    elfutils
+  ]
+  ++ lib.optionals withDriver kernel.moduleBuildDependencies;
+
+  build-system = [ python3.pkgs.setuptools ];
+  dependencies = with python3.pkgs; [
+    brotli
+  ];
+
+  # Marker file preventing driver from being built
+  preBuild = lib.optionals (!withDriver) ''
+    touch README.NO_KERNEL_DRIVER
+  '';
+
+  nativeCheckInputs = with python3.pkgs; [
+    distro
+    pytestCheckHook
+  ];
+
+  # Otherwise chipsec tries and fails import "tpm_cmd"
+  postInstall = ''
+    cp -R chipsec/library/tpm $out/${python3.pkgs.python.sitePackages}/chipsec/library/tpm
+  ''
+  # Allow the kernel module to be loaded manually
+  + lib.optionalString withDriver ''
+    pushd $out/${python3.pkgs.python.sitePackages}/chipsec/helper/linux/
+      xz -k chipsec.ko
+      install -Dm444 chipsec.ko.xz $out/lib/modules/${kernel.modDirVersion}/chipsec.ko.xz
+      rm chipsec.ko.xz
+    popd
+  '';
+
+  pythonImportsCheck = [
+    "chipsec"
+  ];
+
+  meta = {
+    description = "Platform Security Assessment Framework";
+    longDescription = ''
+      CHIPSEC is a framework for analyzing the security of PC platforms
+      including hardware, system firmware (BIOS/UEFI), and platform components.
+      It includes a security test suite, tools for accessing various low level
+      interfaces, and forensic capabilities. It can be run on Windows, Linux,
+      Mac OS X and UEFI shell.
+    '';
+    license = lib.licenses.gpl2Only;
+    homepage = "https://github.com/chipsec/chipsec";
+    maintainers = with lib.maintainers; [
+      johnazoidberg
+      erdnaxe
+      staslyakhov
+    ];
+    platforms = if withDriver then [ "x86_64-linux" ] else with lib.platforms; linux ++ darwin;
+    # https://github.com/chipsec/chipsec/issues/1793
+    broken = withDriver && kernel.kernelOlder "5.4" && kernel.isHardened;
+    mainProgram = "chipsec_main";
+  };
+}
diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
deleted file mode 100644
index d5e53541d06f..000000000000
--- a/pkgs/tools/security/chipsec/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  kernel ? null,
-  elfutils,
-  nasm,
-  python3,
-  withDriver ? false,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "chipsec";
-  version = "1.13.17";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "chipsec";
-    repo = "chipsec";
-    tag = version;
-    hash = "sha256-8QiFIk9bq/yX26jw9aOd6wtt+WDUwfLBUVD5hL30RKE=";
-  };
-
-  patches = [
-    ./log-path.diff
-  ];
-
-  KSRC = lib.optionalString withDriver "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
-
-  nativeBuildInputs = [
-    nasm
-  ]
-  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform elfutils) [
-    elfutils
-  ]
-  ++ lib.optionals withDriver kernel.moduleBuildDependencies;
-
-  build-system = [ python3.pkgs.setuptools ];
-  dependencies = with python3.pkgs; [
-    brotli
-  ];
-
-  # Marker file preventing driver from being built
-  preBuild = lib.optionals (!withDriver) ''
-    touch README.NO_KERNEL_DRIVER
-  '';
-
-  nativeCheckInputs = with python3.pkgs; [
-    distro
-    pytestCheckHook
-  ];
-
-  # Otherwise chipsec tries and fails import "tpm_cmd"
-  postInstall = ''
-    cp -R chipsec/library/tpm $out/${python3.pkgs.python.sitePackages}/chipsec/library/tpm
-  ''
-  # Allow the kernel module to be loaded manually
-  + lib.optionalString withDriver ''
-    pushd $out/${python3.pkgs.python.sitePackages}/chipsec/helper/linux/
-      xz -k chipsec.ko
-      install -Dm444 chipsec.ko.xz $out/lib/modules/${kernel.modDirVersion}/chipsec.ko.xz
-      rm chipsec.ko.xz
-    popd
-  '';
-
-  pythonImportsCheck = [
-    "chipsec"
-  ];
-
-  meta = {
-    description = "Platform Security Assessment Framework";
-    longDescription = ''
-      CHIPSEC is a framework for analyzing the security of PC platforms
-      including hardware, system firmware (BIOS/UEFI), and platform components.
-      It includes a security test suite, tools for accessing various low level
-      interfaces, and forensic capabilities. It can be run on Windows, Linux,
-      Mac OS X and UEFI shell.
-    '';
-    license = lib.licenses.gpl2Only;
-    homepage = "https://github.com/chipsec/chipsec";
-    maintainers = with lib.maintainers; [
-      johnazoidberg
-      erdnaxe
-      staslyakhov
-    ];
-    platforms = if withDriver then [ "x86_64-linux" ] else with lib.platforms; linux ++ darwin;
-    # https://github.com/chipsec/chipsec/issues/1793
-    broken = withDriver && kernel.kernelOlder "5.4" && kernel.isHardened;
-    mainProgram = "chipsec_main";
-  };
-}
diff --git a/pkgs/tools/security/chipsec/log-path.diff b/pkgs/tools/security/chipsec/log-path.diff
deleted file mode 100644
index d91145c74fc7..000000000000
--- a/pkgs/tools/security/chipsec/log-path.diff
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58207a8984a4..bab62fed9a53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1522,11 +1522,6 @@ with pkgs;
 
   certipy = with python3Packages; toPythonApplication certipy-ad;
 
-  chipsec = callPackage ../tools/security/chipsec {
-    kernel = null;
-    withDriver = false;
-  };
-
   fedora-backgrounds = recurseIntoAttrs (callPackage ../data/misc/fedora-backgrounds { });
 
   coconut = with python312Packages; toPythonApplication coconut;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 96a9f223aa00..43335fb607bd 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -373,7 +373,7 @@ in
 
         ch9344 = callPackage ../os-specific/linux/ch9344 { };
 
-        chipsec = callPackage ../tools/security/chipsec {
+        chipsec = callPackage ../by-name/ch/chipsec/package.nix {
           inherit kernel;
           withDriver = true;
         };
