From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fast-hdbscan: init at 0.3.4
Date: Sat, 14 Nov 2026 23:19:43 +0000
Message-ID: <588393.patch.3ed24f7b1659@nixpkgs.nixlore.dev>
In-Reply-To: <588393@nixpkgs.nixlore.dev>
References: <588393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588393/commits/3ed24f7b1659c4f7a559f4ce398ad34703796b9b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multi-core implementation of HDBSCAN for low dimensional
Euclidean spaces

https://github.com/TutteInstitute/fast_hdbscan
---
 .../python-modules/fast-hdbscan/default.nix   | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/fast-hdbscan/default.nix

diff --git a/pkgs/development/python-modules/fast-hdbscan/default.nix b/pkgs/development/python-modules/fast-hdbscan/default.nix
new file mode 100644
index 000000000000..9e6407778755
--- /dev/null
+++ b/pkgs/development/python-modules/fast-hdbscan/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  numba,
+  numpy,
+  pynndescent,
+  pytestCheckHook,
+  scikit-learn,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fast-hdbscan";
+  version = "0.3.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TutteInstitute";
+    repo = "fast_hdbscan";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-c+ZUTeckWsCsGNYQmrhFZxoIIbjgkIT5eQG78leUZ1A=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numba
+    numpy
+    scikit-learn
+  ];
+
+  optional-dependencies = {
+    nndescent = [ pynndescent ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  preCheck = ''
+    export NUMBA_CACHE_DIR=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "fast_hdbscan" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi-core implementation of HDBSCAN for low dimensional Euclidean spaces";
+    homepage = "https://github.com/TutteInstitute/fast_hdbscan";
+    changelog = "https://github.com/TutteInstitute/fast_hdbscan/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 156522047b6d..d32f16f161f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5988,6 +5988,8 @@ self: super: with self; {
 
   fast-colorthief = callPackage ../development/python-modules/fast-colorthief { };
 
+  fast-hdbscan = callPackage ../development/python-modules/fast-hdbscan { };
+
   fast-histogram = callPackage ../development/python-modules/fast-histogram { };
 
   fast-query-parsers = callPackage ../development/python-modules/fast-query-parsers { };
