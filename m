From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.supervision: init at 0.26.1
Date: Wed, 23 Jul 2025 16:04:32 +0000
Message-ID: <427782.patch.5d210c25aa07@nixpkgs.nixlore.dev>
In-Reply-To: <427782@nixpkgs.nixlore.dev>
References: <427782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427782/commits/5d210c25aa07aa87c30321e2adf1c8c23252ee5a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/supervision/default.nix    | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/supervision/default.nix

diff --git a/pkgs/development/python-modules/supervision/default.nix b/pkgs/development/python-modules/supervision/default.nix
new file mode 100644
index 000000000000..07a8416a1a68
--- /dev/null
+++ b/pkgs/development/python-modules/supervision/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  defusedxml,
+  matplotlib,
+  numpy,
+  opencv-python,
+  pillow,
+  pyyaml,
+  requests,
+  scipy,
+  tqdm,
+
+  # optional-dependencies
+  pandas,
+
+  # nativeCheckInputs
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "supervision";
+  version = "0.26.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "roboflow";
+    repo = "supervision";
+    tag = version;
+    hash = "sha256-FDVNPMviONB6JlCWgEyq1gf6dWT2MOGQ+fVtnreNv7g=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    defusedxml
+    matplotlib
+    numpy
+    opencv-python
+    pillow
+    pyyaml
+    requests
+    scipy
+    tqdm
+  ];
+
+  optional-dependencies = {
+    metrics = [
+      pandas
+    ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preInstallCheck = ''
+    # silence matplotlib warning
+    export MPLCONFIGDIR=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [
+    "supervision"
+  ];
+
+  meta = {
+    description = "Reusable computer vision tools";
+    homepage = "https://github.com/roboflow/supervision";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9c97b2259a0..c113dc08ed8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17403,6 +17403,8 @@ self: super: with self; {
 
   supervise-api = callPackage ../development/python-modules/supervise-api { };
 
+  supervision = callPackage ../development/python-modules/supervision { };
+
   supervisor = callPackage ../development/python-modules/supervisor { };
 
   sure = callPackage ../development/python-modules/sure { };
