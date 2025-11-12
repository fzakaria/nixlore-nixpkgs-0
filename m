From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] odmpy: init at 0.8.1
Date: Wed, 12 Nov 2025 07:43:28 +0000
Message-ID: <460870.patch.e036c2c76ac7@nixpkgs.nixlore.dev>
In-Reply-To: <460870@nixpkgs.nixlore.dev>
References: <460870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460870/commits/e036c2c76ac74d6072b7df078316fd3552a9bb08
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../od/odmpy/delete_impure_tests.patch        | 14 +++
 pkgs/by-name/od/odmpy/package.nix             | 85 +++++++++++++++++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/od/odmpy/delete_impure_tests.patch
 create mode 100644 pkgs/by-name/od/odmpy/package.nix

diff --git a/pkgs/by-name/od/odmpy/delete_impure_tests.patch b/pkgs/by-name/od/odmpy/delete_impure_tests.patch
new file mode 100644
index 000000000000..56032fed44a0
--- /dev/null
+++ b/pkgs/by-name/od/odmpy/delete_impure_tests.patch
@@ -0,0 +1,14 @@
+diff --git a/tests/__init__.py b/tests/__init__.py
+index 20e8af4..502ff6a 100644
+--- a/tests/__init__.py
++++ b/tests/__init__.py
+@@ -2,9 +2,7 @@
+
+ # flake8: noqa
+ from .odmpy_tests import OdmpyTests
+-from .libby_tests import LibbyClientTests
+ from .utils_tests import UtilsTests
+ from .odmpy_libby_tests import OdmpyLibbyTests
+ from .odmpy_dl_tests import OdmpyDlTests
+ from .odmpy_shared_tests import ProcessingSharedTests
+-from .overdrive_tests import OverDriveClientTests
diff --git a/pkgs/by-name/od/odmpy/package.nix b/pkgs/by-name/od/odmpy/package.nix
new file mode 100644
index 000000000000..4ba5c1af7809
--- /dev/null
+++ b/pkgs/by-name/od/odmpy/package.nix
@@ -0,0 +1,85 @@
+{
+  ffmpeg,
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  version = "0.8.1";
+in
+python3Packages.buildPythonApplication {
+  pname = "odmpy";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ping";
+    repo = "odmpy";
+    tag = version;
+    hash = "sha256-RWaB/W8ilAKRr0ZSISisCG8Mdgw5LXRCLOl5o1RsmbA=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  postPatch = ''
+    substituteInPlace odmpy/processing/shared.py \
+      --replace-fail '"ffmpeg",' '"${lib.getExe ffmpeg}",'
+
+    substituteInPlace tests/odmpy_dl_tests.py \
+      --replace-fail '"ffprobe",' '"${lib.getExe' ffmpeg "ffprobe"}",'
+  '';
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    eyed3
+    iso639-lang
+    lxml
+    mutagen
+    requests
+    termcolor
+    tqdm
+    typing-extensions
+  ];
+
+  nativeCheckInputs =
+    (with python3Packages; [
+      coverage
+      responses
+      ebooklib
+    ])
+    ++ [
+      writableTmpDirAsHomeHook
+    ];
+
+  pythonImportsCheck = [
+    "odmpy"
+  ];
+
+  patches = [
+    # These tests (perhaps unintentionally?) access the network.
+    ./delete_impure_tests.patch
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    # Strangely, this script does not have a #! nor is executable:
+    # https://github.com/ping/odmpy/blob/0.8.0/.github/workflows/lint-test.yml#L85
+    bash ./run_tests.sh
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Simple command line manager for OverDrive/Libby loans. Download your library loans from the command line";
+    homepage = "https://github.com/ping/odmpy";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jfly ];
+    mainProgram = "odmpy";
+  };
+}
