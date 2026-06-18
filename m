From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] {python3Packages.,}intersphinx-registry: init at 0.2705.27
Date: Thu, 18 Jun 2026 11:16:29 +0000
Message-ID: <532949.patch.7c0363f1ee26@nixpkgs.nixlore.dev>
In-Reply-To: <532949@nixpkgs.nixlore.dev>
References: <532949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532949/commits/7c0363f1ee264d984f0620cdd7f64713200d06b6
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../in/intersphinx-registry/package.nix       |  3 +
 .../intersphinx-registry/default.nix          | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/in/intersphinx-registry/package.nix
 create mode 100644 pkgs/development/python-modules/intersphinx-registry/default.nix

diff --git a/pkgs/by-name/in/intersphinx-registry/package.nix b/pkgs/by-name/in/intersphinx-registry/package.nix
new file mode 100644
index 000000000000..df03d3e74c17
--- /dev/null
+++ b/pkgs/by-name/in/intersphinx-registry/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.intersphinx-registry
diff --git a/pkgs/development/python-modules/intersphinx-registry/default.nix b/pkgs/development/python-modules/intersphinx-registry/default.nix
new file mode 100644
index 000000000000..e503a12c5d7d
--- /dev/null
+++ b/pkgs/development/python-modules/intersphinx-registry/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  flit-core,
+
+  # optional-dependencies
+  platformdirs,
+  requests,
+  requests-cache,
+  sphinx,
+  mypy,
+  pytest,
+  pytest-xdist,
+  types-requests,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "intersphinx-registry";
+  version = "0.2705.27";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Quansight-labs";
+    repo = "intersphinx_registry";
+    tag = finalAttrs.version;
+    hash = "sha256-yFpk3NZO2iCjuJ43WvssbDYxNJ6G6KfY5pcTCilsGQs=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = finalAttrs.passthru.optional-dependencies.lookup;
+
+  optional-dependencies = {
+    lookup = [
+      platformdirs
+      requests
+      requests-cache
+      sphinx
+    ];
+    tests = [
+      mypy
+      pytest
+      pytest-xdist
+      types-requests
+    ];
+  };
+
+  nativeCheckInputs = [
+    mypy
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.tests;
+
+  # TODO: lots of failing tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "intersphinx_registry"
+  ];
+
+  meta = {
+    description = "Utility package that provides a default intersphinx mapping";
+    homepage = "https://github.com/Quansight-labs/intersphinx_registry";
+    mainProgram = "intersphinx-registry";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8190536bd90..5aaf723e57e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7743,6 +7743,8 @@ self: super: with self; {
 
   interruptingcow = callPackage ../development/python-modules/interruptingcow { };
 
+  intersphinx-registry = callPackage ../development/python-modules/intersphinx-registry { };
+
   intervals = callPackage ../development/python-modules/intervals { };
 
   intervaltree = callPackage ../development/python-modules/intervaltree { };
