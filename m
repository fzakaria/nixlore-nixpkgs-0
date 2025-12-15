From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcan: init at 0.5.0
Date: Mon, 15 Dec 2025 15:00:09 +0000
Message-ID: <471049.patch.8f5e971eb2f3@nixpkgs.nixlore.dev>
In-Reply-To: <471049@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049/commits/8f5e971eb2f37175262dd9e0ca978cb759f7964e
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastcan/default.nix        | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastcan/default.nix

diff --git a/pkgs/development/python-modules/fastcan/default.nix b/pkgs/development/python-modules/fastcan/default.nix
new file mode 100644
index 000000000000..72fead1ef8af
--- /dev/null
+++ b/pkgs/development/python-modules/fastcan/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  meson-python,
+  numpy,
+  setuptools,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # dependencies
+  scikit-learn,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "fastcan";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scikit-learn-contrib";
+    repo = "fastcan";
+    tag = "v${version}";
+    hash = "sha256-1ncdzBMJYEwTkpLXS64g+SaEbsiYslX7zN4xbGjUsAA=";
+  };
+
+  build-system = [
+    cython
+    meson-python
+    numpy
+    setuptools
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  dependencies = [ scikit-learn ];
+
+  # Prevent pytest from importing the required python modules from the source instead of $out
+  preCheck = ''
+    rm -f fastcan/__init__.py
+    echo "" > fastcan/narx/__init__.py
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "fastcan" ];
+
+  meta = {
+    description = "Library for fast canonical-correlation-based search algorithm";
+    homepage = "https://github.com/scikit-learn-contrib/fastcan";
+    changelog = "https://github.com/scikit-learn-contrib/fastcan/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 434a4fc41ee5..f6bfff4b63b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5208,6 +5208,8 @@ self: super: with self; {
 
   fastcache = callPackage ../development/python-modules/fastcache { };
 
+  fastcan = callPackage ../development/python-modules/fastcan { };
+
   fastcore = callPackage ../development/python-modules/fastcore { };
 
   fastcrc = callPackage ../development/python-modules/fastcrc { };
