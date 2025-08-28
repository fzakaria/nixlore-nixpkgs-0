From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.travispy: init at 0.3.5
Date: Thu, 28 Aug 2025 06:00:57 +0000
Message-ID: <437792.patch.860995446343@nixpkgs.nixlore.dev>
In-Reply-To: <437792@nixpkgs.nixlore.dev>
References: <437792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437792/commits/860995446343afbd6b2fdc860a2c1936b15d0085
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/travispy/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/travispy/default.nix

diff --git a/pkgs/development/python-modules/travispy/default.nix b/pkgs/development/python-modules/travispy/default.nix
new file mode 100644
index 000000000000..d8d6cbe96baa
--- /dev/null
+++ b/pkgs/development/python-modules/travispy/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  pytestCheckHook,
+  pytest-rerunfailures,
+}:
+
+buildPythonPackage rec {
+  pname = "travispy";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "menegazzo";
+    repo = "travispy";
+    tag = "v${version}";
+    hash = "sha256-jYuRaKtoWaWq6QWinXnuBfqanTCMibouwwWHfcmioGo=";
+  };
+
+  postPatch = ''
+    # Fix deprecated pytest configuration
+    substituteInPlace setup.cfg \
+      --replace-fail "[pytest]" "[tool:pytest]"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-rerunfailures
+  ];
+
+  tests = [
+    "travispy/_tests/"
+  ];
+
+  # Skip tests that require network access
+  disabledTests = [
+    "test_not_authenticated"
+  ];
+
+  pythonImportsCheck = [ "travispy" ];
+
+  meta = {
+    description = "Python API for Travis CI";
+    homepage = "https://github.com/menegazzo/travispy";
+    changelog = "https://github.com/menegazzo/travispy/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 843a94d16e3d..9b74549b52b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18445,6 +18445,8 @@ self: super: with self; {
 
   transmission-rpc = callPackage ../development/python-modules/transmission-rpc { };
 
+  travispy = callPackage ../development/python-modules/travispy { };
+
   trectools = callPackage ../development/python-modules/trectools { };
 
   tree-sitter = callPackage ../development/python-modules/tree-sitter { };
