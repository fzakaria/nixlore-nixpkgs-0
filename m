From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.gputil: init at 1.4.0
Date: Thu, 01 Jan 2026 08:08:36 +0000
Message-ID: <475820.patch.1f2a9b8b306a@nixpkgs.nixlore.dev>
In-Reply-To: <475820@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820/commits/1f2a9b8b306a85aefa707988c176e7ba807dc763
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gputil/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/gputil/default.nix

diff --git a/pkgs/development/python-modules/gputil/default.nix b/pkgs/development/python-modules/gputil/default.nix
new file mode 100644
index 000000000000..8294b949f0fc
--- /dev/null
+++ b/pkgs/development/python-modules/gputil/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  distutils,
+}:
+
+buildPythonPackage rec {
+  pname = "gputil";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "anderskm";
+    repo = "gputil";
+    tag = "v${version}";
+    hash = "sha256-iOyB653BMmDBtK1fM1ZyddjlnaypsuLMOV0sKaBt+yE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ distutils ];
+
+  pythonImportsCheck = [ "GPUtil" ];
+
+  meta = {
+    homepage = "https://github.com/anderskm/gputil";
+    license = lib.licenses.mit;
+    description = "Getting GPU status from NVIDA GPUs using nvidia-smi";
+    changelog = "https://github.com/anderskm/gputil/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [
+      doronbehar
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d37154edde5..b5af7440d508 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6466,6 +6466,8 @@ self: super: with self; {
 
   gpustat = callPackage ../development/python-modules/gpustat { };
 
+  gputil = callPackage ../development/python-modules/gputil { };
+
   gpxpy = callPackage ../development/python-modules/gpxpy { };
 
   gpytorch = callPackage ../development/python-modules/gpytorch { };
