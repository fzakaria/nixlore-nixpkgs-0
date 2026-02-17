From: "Ethan Rooke" <ethan@roo.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcluster: init at 1.3.0
Date: Tue, 17 Feb 2026 00:54:50 +0000
Message-ID: <491228.patch.b81d2a4dc15e@nixpkgs.nixlore.dev>
In-Reply-To: <491228@nixpkgs.nixlore.dev>
References: <491228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491228/commits/b81d2a4dc15eea663c78068b83abc4435da22d77
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastcluster/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastcluster/default.nix

diff --git a/pkgs/development/python-modules/fastcluster/default.nix b/pkgs/development/python-modules/fastcluster/default.nix
new file mode 100644
index 000000000000..a0070a83f629
--- /dev/null
+++ b/pkgs/development/python-modules/fastcluster/default.nix
@@ -0,0 +1,43 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+  pytestCheckHook,
+  numpy,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "fastcluster";
+  version = "1.3.0";
+
+  src = fetchPypi {
+    inherit version pname;
+    hash = "sha256-1SM666XD+qlJx/pqOTRaCfcWzOu9dIVB5XNchmaW3wI=";
+  };
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    scipy
+  ];
+
+  meta = {
+    description = "Fast hierarchical clustering routines for Python";
+    homepage = "https://danifold.net/fastcluster.html";
+    downloadPage = "https://pypi.org/project/fastcluster/";
+    changelog = "https://github.com/fastcluster/fastcluster/blob/v${version}/NEWS.txt";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ erooke ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bc2add0c961..e6a1a8ab973c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5304,6 +5304,8 @@ self: super: with self; {
 
   fastcan = callPackage ../development/python-modules/fastcan { };
 
+  fastcluster = callPackage ../development/python-modules/fastcluster { };
+
   fastcore = callPackage ../development/python-modules/fastcore { };
 
   fastcrc = callPackage ../development/python-modules/fastcrc { };
