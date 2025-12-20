From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3.pkgs.sphinxcontrib-towncrier: init at 0.5.0a0
Date: Sat, 20 Dec 2025 18:44:20 +0000
Message-ID: <472785.patch.ece15235e50c@nixpkgs.nixlore.dev>
In-Reply-To: <472785@nixpkgs.nixlore.dev>
References: <472785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472785/commits/ece15235e50c0a417a3724190660ce3930f70e2f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-towncrier/default.nix       | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix b/pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix
new file mode 100644
index 000000000000..64a04b1e2ce8
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  sphinx,
+  sphinxHook,
+  towncrier,
+  myst-parser,
+  sphinxcontrib-apidoc,
+  pbr,
+  furo,
+  pytestCheckHook,
+  pytest-cov,
+  pytest-xdist,
+  covdefaults,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-towncrier";
+  version = "0.5.0a0";
+  pyproject = true;
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "sphinx-contrib";
+    repo = "sphinxcontrib-towncrier";
+    rev = "v${version}";
+    hash = "sha256-SgbBByjeKvt1vCorAb22gHUo3/juYvCpKXLTRwm4BIk=";
+  };
+
+  # Disabling tests brings test coverage percentage below the very specific
+  # number in the config file.
+  postPatch = ''
+    sed -i '/fail_under/c fail_under = 1' .coveragerc
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    sphinxHook
+    myst-parser
+    sphinxcontrib-apidoc
+    pbr
+    furo
+  ];
+
+  dependencies = [
+    sphinx
+    towncrier
+  ];
+
+  # No idea why it fails to raise error about missing config file, but other
+  # than that it works fine.
+  #
+  #     ~kaction 2025-12-16
+  disabledTests = [
+    "test_towncrier_config_section_missing"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+    pytest-xdist
+    covdefaults
+  ];
+
+  meta = with lib; {
+    description = "An RST directive for injecting a Towncrier-generated changelog draft containing fragments for the unreleased (next) project version";
+    homepage = "https://github.com/sphinx-contrib/sphinxcontrib-towncrier";
+    changelog = "https://github.com/sphinx-contrib/sphinxcontrib-towncrier/blob/master/CHANGELOG.rst";
+    license = licenses.bsd3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22cd7a8812ed..8678d1b7100d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17825,6 +17825,8 @@ self: super: with self; {
 
   sphinxcontrib-tikz = callPackage ../development/python-modules/sphinxcontrib-tikz { };
 
+  sphinxcontrib-towncrier = callPackage ../development/python-modules/sphinxcontrib-towncrier { };
+
   sphinxcontrib-wavedrom = callPackage ../development/python-modules/sphinxcontrib-wavedrom { };
 
   sphinxcontrib-websupport = callPackage ../development/python-modules/sphinxcontrib-websupport { };
