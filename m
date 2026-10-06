From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.turbohtml: init at 1.13.1
Date: Tue, 06 Oct 2026 07:50:15 +0000
Message-ID: <570797.patch.0de66b63edd5@nixpkgs.nixlore.dev>
In-Reply-To: <570797@nixpkgs.nixlore.dev>
References: <570797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570797/commits/0de66b63edd586da356bb790b1f4a7364a2913d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/turbohtml/default.nix      | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/turbohtml/default.nix

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
new file mode 100644
index 000000000000..9bca7ec8e22f
--- /dev/null
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -0,0 +1,84 @@
+{
+  buildPythonPackage,
+  docutils,
+  fetchFromGitHub,
+  httpx2,
+  jinja2,
+  lib,
+  meson,
+  meson-python,
+  ninja,
+  pyperf,
+  pyprojectVersionPatchHook,
+  pytest-codspeed,
+  pytest-mock,
+  pytestCheckHook,
+  tenacity,
+}:
+
+let
+  html5lib-tests = fetchFromGitHub {
+    owner = "html5lib";
+    repo = "html5lib-tests";
+    rev = "9fb614afaa42ce8787840f057b32084308e76549";
+    hash = "sha256-I9Sp8wCO0oXRzdmIsR889fSlzM8GXUoDc7tFUuDBmKk=";
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "turbohtml";
+  version = "1.13.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tox-dev";
+    repo = "turbohtml";
+    tag = finalAttrs.version;
+    hash = "sha256-ztkdLZll4kbDFLw+ZDSjcsRw93ltPhHQFXHrWoq2ITM=";
+  };
+
+  postPatch = ''
+    rmdir tests/html5lib-tests
+    ln -s ${html5lib-tests} tests/html5lib-tests
+
+    patchShebangs tools
+  '';
+
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = [
+    meson
+    meson-python
+    ninja
+  ];
+
+  pythonImportsCheck = [ "turbohtml" ];
+
+  nativeCheckInputs = [
+    docutils
+    httpx2
+    jinja2
+    pyperf
+    pytest-codspeed
+    pytest-mock
+    pytestCheckHook
+    tenacity
+  ];
+
+  disabledTestPaths = [
+    # we cannot generate the version from git
+    "tests/build/test_generate_version.py"
+    # tests depend on submodules
+    "tests/conformance"
+    "tests/url/test_idna.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/tox-dev/turbohtml/blob/${finalAttrs.src.tag}/docs/changelog.rst";
+    description = "Fast, fully typed HTML toolkit for Python, powered by a C-accelerated core";
+    homepage = "https://github.com/tox-dev/turbohtml";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bab3400bde4..b8d47bc0f3be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21335,6 +21335,8 @@ self: super: with self; {
 
   tunit = callPackage ../development/python-modules/tunit { };
 
+  turbohtml = callPackage ../development/python-modules/turbohtml { };
+
   turnt = callPackage ../development/python-modules/turnt { };
 
   turrishw = callPackage ../development/python-modules/turrishw { };
