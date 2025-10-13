From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] python3Packages.developer-disk-image: init at 0.2.0
Date: Mon, 13 Oct 2025 03:47:54 +0000
Message-ID: <451546.patch.c2f120ffa7bf@nixpkgs.nixlore.dev>
In-Reply-To: <451546@nixpkgs.nixlore.dev>
References: <451546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451546/commits/c2f120ffa7bf5acdc76def1856730f62e3da798c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../developer-disk-image/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/developer-disk-image/default.nix

diff --git a/pkgs/development/python-modules/developer-disk-image/default.nix b/pkgs/development/python-modules/developer-disk-image/default.nix
new file mode 100644
index 000000000000..c9fb5931e337
--- /dev/null
+++ b/pkgs/development/python-modules/developer-disk-image/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "developer-disk-image";
+  version = "0.2.0";
+  pyproject = true;
+
+  # GitHub archive is way too large
+  src = fetchPypi {
+    pname = "developer_disk_image";
+    inherit version;
+    hash = "sha256-21aLIuwznYtWsprptCAjDq4yL+ab50zZn9Dv+w7y4o8=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [ "developer_disk_image" ];
+
+  # tests connect to github.com
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/doronz88/DeveloperDiskImage/releases/tag/v${version}";
+    description = "Download DeveloperDiskImage ans Personalized images from GitHub";
+    homepage = "https://github.com/doronz88/DeveloperDiskImage";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "developer_disk_image";
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25e69c93f00e..ea155a9fb524 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3651,6 +3651,8 @@ self: super: with self; {
 
   detectron2 = callPackage ../development/python-modules/detectron2 { };
 
+  developer-disk-image = callPackage ../development/python-modules/developer-disk-image { };
+
   devgoldyutils = callPackage ../development/python-modules/devgoldyutils { };
 
   devialet = callPackage ../development/python-modules/devialet { };
