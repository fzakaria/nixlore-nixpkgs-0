From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amd-debug-tools: init at 0.2.10
Date: Sat, 15 Nov 2025 15:34:23 +0000
Message-ID: <461957.patch.1e9026a82d48@nixpkgs.nixlore.dev>
In-Reply-To: <461957@nixpkgs.nixlore.dev>
References: <461957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461957/commits/1e9026a82d48cab19633eed024a83bc2a033adbd
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amd-debug-tools/package.nix | 63 +++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/am/amd-debug-tools/package.nix

diff --git a/pkgs/by-name/am/amd-debug-tools/package.nix b/pkgs/by-name/am/amd-debug-tools/package.nix
new file mode 100644
index 000000000000..d31c9f3cdc91
--- /dev/null
+++ b/pkgs/by-name/am/amd-debug-tools/package.nix
@@ -0,0 +1,63 @@
+{
+  acpica-tools,
+  ethtool,
+  fetchgit,
+  lib,
+  libdisplay-info,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "amd-debug-tools";
+  version = "0.2.10";
+  pyproject = true;
+
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git";
+    rev = version;
+    hash = "sha256-tbykQ8tc6YKHjKEHA9Ml7Z7MjDQzMGXtTwMG9buiovg=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    dbus-fast
+    jinja2
+    matplotlib
+    packaging
+    pandas
+    pyudev
+    seaborn
+    tabulate
+  ];
+
+  # Not available in nixpkgs as of 2025-11-15.
+  pythonRemoveDeps = [
+    "cysystemd"
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        acpica-tools
+        ethtool
+        libdisplay-info
+      ]
+    }"
+  ];
+
+  # Tests require hardware-specific features
+  doCheck = false;
+
+  meta = {
+    description = "Debug tools for AMD systems";
+    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ samuela ];
+    platforms = lib.platforms.linux;
+    mainProgram = "amd-s2idle";
+  };
+}
