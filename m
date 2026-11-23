From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.pytest-ticket: init at 0-unstable-2025-05-15
Date: Mon, 23 Nov 2026 02:56:51 +0000
Message-ID: <591949.patch.2367074e0934@nixpkgs.nixlore.dev>
In-Reply-To: <591949@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949/commits/2367074e0934e09a9c95fa3172d8ddf94e9dae14
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2856e4f683a3e160830fba469f2e6e230cc22f95)
---
 .../python-modules/pytest-ticket/default.nix  | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-ticket/default.nix

diff --git a/pkgs/development/python-modules/pytest-ticket/default.nix b/pkgs/development/python-modules/pytest-ticket/default.nix
new file mode 100644
index 000000000000..817b0dd7c074
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-ticket/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  hatch-requirements-txt,
+  pytest,
+  unstableGitUpdater,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-ticket";
+  version = "0-unstable-2025-05-15";
+  pyproject = true;
+
+  # hatch-vcs validates this against PEP 440 and 0-unstable-* is not a valid PEP 440 version string
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = builtins.elemAt (builtins.split "-" finalAttrs.version) 0;
+
+  src = fetchFromGitHub {
+    owner = "next-actions";
+    repo = "pytest-ticket";
+    rev = "9f77e77d99ee25a65cad2ab07815884bf7271552";
+    hash = "sha256-oR0kwrr8nnrVpWc27pOtM+6K00llTQGRTpvKmOyCIYY=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+    hatch-requirements-txt
+  ];
+
+  dependencies = [
+    pytest
+  ];
+
+  # Patch requirements.txt out of the package
+  postInstall = ''
+    rm -f $out/lib/python*/site-packages/requirements.txt
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "pytest plugin that adds the ability to filter test cases by an associated ticket of a tracker of your choice";
+    homepage = "https://github.com/next-actions/pytest-ticket";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ joaosreis ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d642c75ac4b1..92cef15fbf67 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15733,6 +15733,8 @@ self: super: with self; {
 
   pytest-textual-snapshot = callPackage ../development/python-modules/pytest-textual-snapshot { };
 
+  pytest-ticket = callPackage ../development/python-modules/pytest-ticket { };
+
   pytest-timeout = callPackage ../development/python-modules/pytest-timeout { };
 
   pytest-tornado = callPackage ../development/python-modules/pytest-tornado { };
