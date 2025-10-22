From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.linstor-api-py: init at 1.26.1
Date: Wed, 22 Oct 2025 17:27:18 +0000
Message-ID: <454617.patch.35a85323c359@nixpkgs.nixlore.dev>
In-Reply-To: <454617@nixpkgs.nixlore.dev>
References: <454617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454617/commits/35a85323c3593d54addd1e4592ea9e2efd997405
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/linstor-api-py/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/linstor-api-py/default.nix

diff --git a/pkgs/development/python-modules/linstor-api-py/default.nix b/pkgs/development/python-modules/linstor-api-py/default.nix
new file mode 100644
index 000000000000..77e8e86a830a
--- /dev/null
+++ b/pkgs/development/python-modules/linstor-api-py/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  distutils,
+}:
+
+buildPythonPackage rec {
+  pname = "linstor-api-py";
+  version = "1.26.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LINBIT";
+    repo = "linstor-api-py";
+    tag = "v${version}";
+    hash = "sha256-AQMK838P+l0BKaCSOO/+FxNVN3PZsC05n5zgut86RZs=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    distutils
+  ];
+
+  pythonImportsCheck = [
+    "linstor"
+  ];
+
+  meta = {
+    description = "LINSTOR Python API";
+    homepage = "https://github.com/LINBIT/linstor-api-py";
+    changelog = "https://github.com/LINBIT/linstor-api-py/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2a77471386..72a22100bf20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8518,6 +8518,8 @@ self: super: with self; {
 
   linode-metadata = callPackage ../development/python-modules/linode-metadata { };
 
+  linstor-api-py = callPackage ../development/python-modules/linstor-api-py { };
+
   linuxfd = callPackage ../development/python-modules/linuxfd { };
 
   linuxpy = callPackage ../development/python-modules/linuxpy { };
