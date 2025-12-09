From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.voxelmorph: init at 0.3-unstable-2025-12-08
Date: Tue, 09 Dec 2025 17:11:12 +0000
Message-ID: <469354.patch.bf2af54054da@nixpkgs.nixlore.dev>
In-Reply-To: <469354@nixpkgs.nixlore.dev>
References: <469354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469354/commits/bf2af54054da6f97f6c0a486442731e983eb1ecd
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/voxelmorph/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/voxelmorph/default.nix

diff --git a/pkgs/development/python-modules/voxelmorph/default.nix b/pkgs/development/python-modules/voxelmorph/default.nix
new file mode 100644
index 000000000000..4dfb2b7f3508
--- /dev/null
+++ b/pkgs/development/python-modules/voxelmorph/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  neurite,
+  scikit-image,
+  torch,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "voxelmorph";
+  version = "0.3-unstable-2025-12-08";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "voxelmorph";
+    repo = "voxelmorph";
+    rev = "b5cf28f89e2e45bbe2b6071668ac77e95c998b81";
+    hash = "sha256-UnLwprsJxkdeeZsgs2UEdCZB6+hJc/GEo+ZPZ8HDISs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    neurite
+    scikit-image
+    torch
+  ];
+
+  pythonImportsCheck = [ "voxelmorph" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Unsupervised learning for image registration";
+    homepage = "https://github.com/voxelmorph/voxelmorph";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf0aeeeba5fb..6a8211214fa7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20215,6 +20215,8 @@ self: super: with self; {
 
   vowpalwabbit = callPackage ../development/python-modules/vowpalwabbit { };
 
+  voxelmorph = callPackage ../development/python-modules/voxelmorph { };
+
   vpk = callPackage ../development/python-modules/vpk { };
 
   vprof = callPackage ../development/python-modules/vprof { };
