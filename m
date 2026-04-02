From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.psutil_7_1: init at 7.1.2
Date: Thu, 02 Apr 2026 06:47:43 +0000
Message-ID: <505924.patch.1c66dc1e45b9@nixpkgs.nixlore.dev>
In-Reply-To: <505924@nixpkgs.nixlore.dev>
References: <505924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505924/commits/1c66dc1e45b9ec905345cc877d7c42db8a3b3c87
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/psutil/7_1.nix | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/psutil/7_1.nix

diff --git a/pkgs/development/python-modules/psutil/7_1.nix b/pkgs/development/python-modules/psutil/7_1.nix
new file mode 100644
index 000000000000..804711ed507a
--- /dev/null
+++ b/pkgs/development/python-modules/psutil/7_1.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "psutil";
+  version = "7.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "giampaolo";
+    repo = "psutil";
+    tag = "release-${version}";
+    hash = "sha256-LyGnLrq+SzCQmz8/P5DOugoNEyuH0IC7uIp8UAPwH0U=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Segfaults on darwin:
+  # https://github.com/giampaolo/psutil/issues/1715
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  # Only test_system.py is enabled; other test files require hardware access
+  # or fail in the sandbox (e.g. process, network, memory tests).
+  enabledTestPaths = [
+    # $out is needed because psutil 7.1.x has tests inside the psutil package
+    # (not top-level like 7.2.x) and C extensions are only in the installed output
+    "${placeholder "out"}/${python.sitePackages}/psutil/tests/test_system.py"
+  ];
+
+  disabledTests = [
+    # Some of the tests have build-system hardware-based impurities (like
+    # reading temperature sensor values).  Disable them to avoid the failures
+    # that sometimes result.
+    "cpu_freq"
+    "cpu_times"
+    "disk_io_counters"
+    "sensors_battery"
+    "sensors_temperatures"
+    "user"
+    "test_disk_partitions" # problematic on Hydra's Linux builders, apparently
+  ];
+
+  pythonImportsCheck = [ "psutil" ];
+
+  meta = {
+    description = "Process and system utilization information interface";
+    homepage = "https://github.com/giampaolo/psutil";
+    changelog = "https://github.com/giampaolo/psutil/blob/${src.tag}/HISTORY.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ matteopacini ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 72c71514d080..537fc2fc8930 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12965,6 +12965,8 @@ self: super: with self; {
 
   psutil-home-assistant = callPackage ../development/python-modules/psutil-home-assistant { };
 
+  psutil_7_1 = callPackage ../development/python-modules/psutil/7_1.nix { };
+
   psychrolib = callPackage ../development/python-modules/psychrolib { };
 
   psycopg = callPackage ../development/python-modules/psycopg { };
