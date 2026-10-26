From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.freud-analysis: rename from freud
Date: Mon, 26 Oct 2026 20:35:32 +0000
Message-ID: <579385.patch.2bdf8970590d@nixpkgs.nixlore.dev>
In-Reply-To: <579385@nixpkgs.nixlore.dev>
References: <579385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579385/commits/2bdf8970590d0c3a0345fc2a1e4b545714c7a5a2
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #532778 added `pythonMetadataCheckPhase`, which would have raised the
mismatch between upstream's GitHub repository name and the
`project.name` they use in their `pyproject.toml`. They started using
`freud-analysis` first in [3.2.0], so this rename should have been part
of the [3.1.0 -> 3.3.1 version bump][2].

[1]: https://github.com/glotzerlab/freud/commit/486a82cd7a7b0416d6ca0ea335ce4ae349ea2581
[2]: https://github.com/NixOS/nixpkgs/commit/4c8c77bcb69fec0a4b395da9f83ac0b16a6384aa
---
 .../python-modules/freud-analysis/default.nix | 109 ++++++++++++++++++
 .../python-modules/freud/default.nix          | 109 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 +-
 4 files changed, 111 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/development/python-modules/freud-analysis/default.nix
 delete mode 100644 pkgs/development/python-modules/freud/default.nix

diff --git a/pkgs/development/python-modules/freud-analysis/default.nix b/pkgs/development/python-modules/freud-analysis/default.nix
new file mode 100644
index 000000000000..bec88cab416d
--- /dev/null
+++ b/pkgs/development/python-modules/freud-analysis/default.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  numpy,
+  scikit-build-core,
+
+  # nativeBuildInputs
+  cmake,
+  ninja,
+
+  # buildInputs
+  nanobind,
+  onetbb,
+
+  # dependencies
+  parsnip-cif,
+  rowan,
+  scipy,
+
+  # tests
+  gsd,
+  matplotlib,
+  pytestCheckHook,
+  sympy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "freud-analysis";
+  version = "3.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "glotzerlab";
+    repo = "freud";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-NRI3cv3yQxAwkGxh0CFYEERNkjP51Z58vtCV9GlIESY=";
+  };
+
+  # Because we prefer to not `leaveDotGit`, we need to fool upstream into
+  # thinking we left the .git files in the submodules, so cmake won't think we
+  # didn't initialize them. Upstream doesn't support using the system wide
+  # installed version of these libraries, and it's probably aint's worth the
+  # hassle, because upstream also doesn't distribute all of these dependencies'
+  # libraries, and probably it uses only what it needs.
+  preConfigure = ''
+    touch extern/{voro++,fsph,Eigen}/.git
+  '';
+
+  build-system = [
+    cython
+    numpy
+    scikit-build-core
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+  dontUseCmakeConfigure = true;
+  buildInputs = [
+    nanobind
+    onetbb
+  ];
+
+  dependencies = [
+    numpy
+    parsnip-cif
+    rowan
+    scipy
+  ];
+
+  nativeCheckInputs = [
+    gsd
+    matplotlib
+    pytestCheckHook
+    sympy
+  ];
+  # https://github.com/NixOS/nixpkgs/issues/255262
+  preCheck = ''
+    rm -rf freud
+  '';
+
+  disabledTests = [
+    # 4 tests fail with:
+    #
+    # AttributeError: module 'scipy.special' has no attribute 'sph_harm'
+    #
+    # See: https://github.com/glotzerlab/freud/issues/1408
+    "test_ld"
+    "test_multiple_l"
+    "test_qlmi"
+    "test_query_point_ne_points"
+  ];
+
+  pythonImportsCheck = [ "freud" ];
+
+  meta = {
+    description = "Powerful, efficient particle trajectory analysis in scientific Python";
+    homepage = "https://github.com/glotzerlab/freud";
+    changelog = "https://github.com/glotzerlab/freud/blob/${finalAttrs.src.tag}/ChangeLog.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
deleted file mode 100644
index 9a1af6fff4cb..000000000000
--- a/pkgs/development/python-modules/freud/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  cython,
-  numpy,
-  scikit-build-core,
-
-  # nativeBuildInputs
-  cmake,
-  ninja,
-
-  # buildInputs
-  nanobind,
-  onetbb,
-
-  # dependencies
-  parsnip-cif,
-  rowan,
-  scipy,
-
-  # tests
-  gsd,
-  matplotlib,
-  pytestCheckHook,
-  sympy,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "freud";
-  version = "3.5.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "glotzerlab";
-    repo = "freud";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-NRI3cv3yQxAwkGxh0CFYEERNkjP51Z58vtCV9GlIESY=";
-  };
-
-  # Because we prefer to not `leaveDotGit`, we need to fool upstream into
-  # thinking we left the .git files in the submodules, so cmake won't think we
-  # didn't initialize them. Upstream doesn't support using the system wide
-  # installed version of these libraries, and it's probably aint's worth the
-  # hassle, because upstream also doesn't distribute all of these dependencies'
-  # libraries, and probably it uses only what it needs.
-  preConfigure = ''
-    touch extern/{voro++,fsph,Eigen}/.git
-  '';
-
-  build-system = [
-    cython
-    numpy
-    scikit-build-core
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-  dontUseCmakeConfigure = true;
-  buildInputs = [
-    nanobind
-    onetbb
-  ];
-
-  dependencies = [
-    numpy
-    parsnip-cif
-    rowan
-    scipy
-  ];
-
-  nativeCheckInputs = [
-    gsd
-    matplotlib
-    pytestCheckHook
-    sympy
-  ];
-  # https://github.com/NixOS/nixpkgs/issues/255262
-  preCheck = ''
-    rm -rf freud
-  '';
-
-  disabledTests = [
-    # 4 tests fail with:
-    #
-    # AttributeError: module 'scipy.special' has no attribute 'sph_harm'
-    #
-    # See: https://github.com/glotzerlab/freud/issues/1408
-    "test_ld"
-    "test_multiple_l"
-    "test_qlmi"
-    "test_query_point_ne_points"
-  ];
-
-  pythonImportsCheck = [ "freud" ];
-
-  meta = {
-    description = "Powerful, efficient particle trajectory analysis in scientific Python";
-    homepage = "https://github.com/glotzerlab/freud";
-    changelog = "https://github.com/glotzerlab/freud/blob/${finalAttrs.src.tag}/ChangeLog.md";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4daf2a74eb9c..58e2d3e3f441 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -290,6 +290,7 @@ mapAliases {
   flufl_i18n = throw "'flufl_i18n' has been renamed to/replaced by 'flufl-i18n'"; # Converted to throw 2025-10-29
   flufl_lock = throw "'flufl_lock' has been renamed to/replaced by 'flufl-lock'"; # Converted to throw 2025-10-29
   FormEncode = throw "'FormEncode' has been renamed to/replaced by 'formencode'"; # Converted to throw 2025-10-29
+  freud = freud-analysis; # Added 2026-10-26
   fuse = throw "'fuse-python' was removed, because it is stuck on the old, unmaintained fuse 2.x"; # Added 2026-05-30
   fvs = throw "'fvs' has been removed due to being unused"; # Added 2026-05-23
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 744e4d5e27ba..03f7174e7b15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6584,7 +6584,7 @@ self: super: with self; {
 
   fressnapftracker = callPackage ../development/python-modules/fressnapftracker { };
 
-  freud = callPackage ../development/python-modules/freud { };
+  freud-analysis = callPackage ../development/python-modules/freud-analysis { };
 
   frictionless = callPackage ../development/python-modules/frictionless { };
 
