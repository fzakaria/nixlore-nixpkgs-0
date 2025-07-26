From: "timoteuszelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] framework-led-matrix-monitor: 1.1.1
Date: Sat, 26 Jul 2025 14:36:27 +0000
Message-ID: <428617.patch.43485b34f6e3@nixpkgs.nixlore.dev>
In-Reply-To: <428617@nixpkgs.nixlore.dev>
References: <428617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428617/commits/43485b34f6e3c6f01840f5af264ff21fb014b774
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../framework-led-matrix-monitor/package.nix  | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/fr/framework-led-matrix-monitor/package.nix

diff --git a/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix b/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix
new file mode 100644
index 000000000000..73c3b17cae59
--- /dev/null
+++ b/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "framework-led-matrix-monitor";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "timoteuszelle";
+    repo = "led-matrix";
+    rev = "v1.1.1";
+    hash = "sha256-6JDJCE5DiEUxdoP6xORZgzvrCGBbRTIbdw7hUS1Rxok=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    numpy
+    psutil
+    pyserial
+    evdev
+    pynput
+  ];
+
+  # No tests available in upstream
+  doCheck = false;
+
+  meta = with lib; {
+    description = "System monitor for Framework 16 LED matrix modules";
+    longDescription = ''
+      A Python application that displays real-time system performance
+      metrics on Framework 16 laptop LED matrix panels. Shows CPU utilization,
+      memory usage, battery status, disk I/O, network activity, temperatures,
+      and fan speeds across the left and right LED matrix modules.
+
+      This package includes additional enhancements beyond the original,
+      such as a plugin system, NixOS integration, and improved Linux support.
+    '';
+    homepage = "https://github.com/timoteuszelle/led-matrix";
+    changelog = "https://github.com/timoteuszelle/led-matrix/blob/main/VERSION.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ timoteuszelle ];
+    platforms = lib.platforms.linux;
+    mainProgram = "framework-led-matrix-monitor";
+  };
+}
