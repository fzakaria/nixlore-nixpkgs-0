From: "Darkone Linux" <darkone@darkone.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.rtimulib2: init at 8.1.0
Date: Sat, 27 Jun 2026 11:02:01 +0000
Message-ID: <535993.patch.983b83ad1b78@nixpkgs.nixlore.dev>
In-Reply-To: <535993@nixpkgs.nixlore.dev>
References: <535993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535993/commits/983b83ad1b780a361c022c45d16ac30465aebe5d
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rtimulib2/default.nix      | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/rtimulib2/default.nix

diff --git a/pkgs/development/python-modules/rtimulib2/default.nix b/pkgs/development/python-modules/rtimulib2/default.nix
new file mode 100644
index 000000000000..899592ee26c4
--- /dev/null
+++ b/pkgs/development/python-modules/rtimulib2/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "rtimulib2";
+
+  # Version comes from RTIMULibVersion.txt; the wheel reports the same.
+  version = "8.1.0";
+
+  src = fetchFromGitHub {
+    owner = "seandepagnier";
+    repo = "RTIMULib2";
+    rev = "810272f36db3b8b8486ac1f495b6d6222edb480c";
+    hash = "sha256-AZ3q2MEa5orJm3GCpPGfvzVFKV88Uwux4wul8QXttEA=";
+  };
+
+  # setup.py reads ../../RTIMULibVersion.txt and ../../RTIMULib relative to
+  # this dir; both resolve into the unpacked tree.
+  sourceRoot = "${src.name}/Linux/python";
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "RTIMU" ];
+
+  meta = {
+    description = "richards-tech IMU sensor fusion library, Python binding (pypilot fork)";
+    homepage = "https://github.com/seandepagnier/RTIMULib2";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.darkone ];
+    platforms = lib.platforms.linux;
+  };
+}
