From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] pyre2: init at 0.3.1
Date: Sat, 02 May 2026 16:41:37 +0000
Message-ID: <515907.patch.0a180f225d2f@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/0a180f225d2f832a601b9e90c8d51eff4a2eb3da
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyre2/default.nix          | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyre2/default.nix

diff --git a/pkgs/development/python-modules/pyre2/default.nix b/pkgs/development/python-modules/pyre2/default.nix
new file mode 100644
index 000000000000..2dba23db2754
--- /dev/null
+++ b/pkgs/development/python-modules/pyre2/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  cmake,
+  ninja,
+  cython,
+  pybind11,
+  re2,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyre2";
+  version = "0.3.10";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "andreasvc";
+    repo = "pyre2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QF9DSxxsVkCtwzKtwUetN2Nk8TvDPVV4lPz1BYW/1AY=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-quiet '"cmake (>=3.18,<4.0.0)",' '"cmake (>=3.18,<5.0.0)",'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    cython
+    pybind11
+  ];
+
+  pythonRelaxDeps = [
+    "cmake"
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  buildInputs = [
+    re2
+  ];
+
+  # pyre2 setup.py calls cmake themselves, but we want to help it find the re2 library
+  # Actually, the setup.py is quite custom. Let's see if it works as-is.
+  # If not, we might need to disable the custom build_ext or configure it.
+
+  dontUseCmakeConfigure = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "re2" ];
+
+  meta = {
+    description = "Regular expression library using RE2";
+    homepage = "https://github.com/andreasvc/pyre2";
+    changelog = "https://github.com/andreasvc/pyre2/blob/v${finalAttrs.version}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e61cda7ba06b..63d602733f0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16077,6 +16077,7 @@ self: super: with self; {
 
   pyre-extensions = callPackage ../development/python-modules/pyre-extensions { };
 
+  pyre2 = callPackage ../development/python-modules/pyre2 { };
   pyreadstat = callPackage ../development/python-modules/pyreadstat { };
 
   pyrealsense2 = toPythonModule (
