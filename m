From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/39] python3Packages.spandrel: init at 0.4.1
Date: Wed, 10 Sep 2025 17:58:09 +0000
Message-ID: <441841.patch.4e52757d979e@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/4e52757d979e1ce989ea282018308ef15f96b13a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spandrel/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/spandrel/default.nix

diff --git a/pkgs/development/python-modules/spandrel/default.nix b/pkgs/development/python-modules/spandrel/default.nix
new file mode 100644
index 000000000000..cf0962345568
--- /dev/null
+++ b/pkgs/development/python-modules/spandrel/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  setuptools,
+
+  einops,
+  numpy,
+  safetensors,
+  torch,
+  torchvision,
+  typing-extensions,
+}:
+buildPythonPackage rec {
+  pname = "spandrel";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chaiNNer-org";
+    repo = "spandrel";
+    rev = "v${version}";
+    hash = "sha256-saRSosJ/pXmhLX5VqK3IBwT1yo14kD4nwNw0bCT2o5w=";
+  };
+  # weird nested pyproject.toml
+  sourceRoot = "${src.name}/libs/spandrel";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    einops
+    numpy
+    safetensors
+    torch
+    torchvision
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "spandrel" ];
+
+  # not running pytest tests as you'd need to `cd` back to the root
+  # and the tests all attempt to fetch remote models
+
+  meta = {
+    description = "Library for loading and running pre-trained PyTorch models";
+    homepage = "https://github.com/chaiNNer-org/spandrel/";
+    license = lib.licenses.mit; # gpl3 prior to 0.3.0
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 723d60529351..8f79ff937edf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18505,6 +18505,8 @@ self: super: with self; {
 
   spake2 = callPackage ../development/python-modules/spake2 { };
 
+  spandrel = callPackage ../development/python-modules/spandrel { };
+
   spark-parser = callPackage ../development/python-modules/spark-parser { };
 
   sparklines = callPackage ../development/python-modules/sparklines { };
