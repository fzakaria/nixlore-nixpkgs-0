From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.datalad-core: init at 0.3.0
Date: Tue, 24 Nov 2026 14:42:33 +0000
Message-ID: <592601.patch.3edb1362b992@nixpkgs.nixlore.dev>
In-Reply-To: <592601@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601/commits/3edb1362b992fd950f085d700755e1a5a08ece60
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/datalad-core/default.nix   | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/datalad-core/default.nix

diff --git a/pkgs/development/python-modules/datalad-core/default.nix b/pkgs/development/python-modules/datalad-core/default.nix
new file mode 100644
index 000000000000..462f0638334f
--- /dev/null
+++ b/pkgs/development/python-modules/datalad-core/default.nix
@@ -0,0 +1,73 @@
+{
+  buildPythonPackage,
+  datalad,
+  datasalad,
+  fetchgit,
+  git,
+  git-annex,
+  hatch-vcs,
+  hatchling,
+  lib,
+  looseversion,
+  more-itertools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "datalad-core";
+  version = "0.3.0-unstable-2026-07-20";
+  pyproject = true;
+
+  src = fetchgit {
+    url = "https://hub.datalad.org/datalad/datalad-core.git";
+    # no v0.3.0 tag
+    rev = "4b316b571b2ed6a0e6c4fd4f818170f37786b2f7";
+    hash = "sha256-+87pMoHFv1630jwumTQ9FcERNpXlOmGSyFvgau1EblI=";
+  };
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.3.0";
+
+  nativeBuildInputs = [
+    git
+  ];
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    datalad
+    datasalad
+    looseversion
+    more-itertools
+  ];
+
+  optional-dependencies = {
+    annex = [ git-annex ];
+  };
+
+  disabledTests = [
+    "test_call_annex_json_lines"
+    "test_call_git_oneline"
+  ];
+
+  nativeCheckInputs = [
+    datasalad
+    git-annex
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.annex;
+
+  pythonImportsCheck = [ "datalad_core" ];
+
+  meta = {
+    description = "Core library for the datalad-framework";
+    homepage = "https://www.datalad.org";
+    changelog = "https://hub.datalad.org/datalad/datalad-core/src/branch/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      gador
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae933f4122a8..e390de3504e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4184,6 +4184,8 @@ self: super: with self; {
 
   datalad = callPackage ../development/python-modules/datalad { };
 
+  datalad-core = callPackage ../development/python-modules/datalad-core { };
+
   datalad-gooey = callPackage ../development/python-modules/datalad-gooey { };
 
   datalad-next = callPackage ../development/python-modules/datalad-next { };
