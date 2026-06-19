From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.supervision: init at 0.29.0.post0
Date: Fri, 19 Jun 2026 05:22:57 +0000
Message-ID: <533190.patch.548c711ffbbd@nixpkgs.nixlore.dev>
In-Reply-To: <533190@nixpkgs.nixlore.dev>
References: <533190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533190/commits/548c711ffbbd29c3451fb0a62869a0d72a93be05
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/supervision/default.nix    | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/supervision/default.nix

diff --git a/pkgs/development/python-modules/supervision/default.nix b/pkgs/development/python-modules/supervision/default.nix
new file mode 100644
index 000000000000..86ce283c7c2c
--- /dev/null
+++ b/pkgs/development/python-modules/supervision/default.nix
@@ -0,0 +1,64 @@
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
+  pydeprecate,
+  pyyaml,
+  requests,
+  scipy,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "supervision";
+  version = "0.29.0.post0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "roboflow";
+    repo = "supervision";
+    tag = finalAttrs.version;
+    hash = "sha256-Pug95Srb8dv+3QctaZzF5Gz88eaOmlw4OkZWI7QFsXI=";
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
+    pydeprecate
+    pyyaml
+    requests
+    scipy
+    tqdm
+  ];
+
+  # Tests require network access and GPU/model resources.
+  doCheck = false;
+
+  pythonImportsCheck = [ "supervision" ];
+
+  meta = {
+    description = "Set of easy-to-use utils that will come in handy in any Computer Vision project";
+    homepage = "https://github.com/roboflow/supervision";
+    changelog = "https://github.com/roboflow/supervision/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mahyarmirrashed ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7982dfd7e34f..7e5ab9da1574 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19246,6 +19246,8 @@ self: super: with self; {
 
   supervise-api = callPackage ../development/python-modules/supervise-api { };
 
+  supervision = callPackage ../development/python-modules/supervision { };
+
   supervisor = callPackage ../development/python-modules/supervisor { };
 
   sure = callPackage ../development/python-modules/sure { };
