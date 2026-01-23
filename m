From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pybatfish: init at 0.36.0
Date: Fri, 23 Jan 2026 16:27:01 +0000
Message-ID: <483109.patch.d00f2bad211e@nixpkgs.nixlore.dev>
In-Reply-To: <483109@nixpkgs.nixlore.dev>
References: <483109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483109/commits/d00f2bad211eb79a8291e10d931c9218cf7fe65d
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybatfish/default.nix      | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybatfish/default.nix

diff --git a/pkgs/development/python-modules/pybatfish/default.nix b/pkgs/development/python-modules/pybatfish/default.nix
new file mode 100644
index 000000000000..5e3eddc5c754
--- /dev/null
+++ b/pkgs/development/python-modules/pybatfish/default.nix
@@ -0,0 +1,90 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+
+  # build system
+  setuptools,
+
+  # dependencies
+  attrs,
+  deepdiff,
+  pandas,
+  python-dateutil,
+  pyyaml,
+  requests,
+  requests-toolbelt,
+  simplejson,
+  urllib3,
+
+  # optional dependencies
+  absl-py,
+  capirca,
+
+  # test dependencies
+  pytest-cov,
+  pytestCheckHook,
+  responses,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pybatfish";
+  version = "0.36.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "batfish";
+    repo = "pybatfish";
+    tag = "v2025.07.07";
+    hash = "sha256-rjR/VgEwBAtINk1f0aGmO63OMzWuFgYiC7puLazTqBY=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/batfish/pybatfish/commit/f3e49aa456b53130a3d0b832d1306abbd17425cd.patch";
+      hash = "sha256-3fU5FYkiPAqgsZ6bNHs/RroHD8Ic8dJyO6X8xL3c61U=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    attrs
+    deepdiff
+    pandas
+    python-dateutil
+    pyyaml
+    requests
+    requests-toolbelt
+    simplejson
+    urllib3
+  ];
+
+  optional-dependencies = {
+    capirca = [
+      absl-py
+      capirca
+    ];
+  };
+
+  pythonImportsCheck = [ "pybatfish" ];
+
+  nativeCheckInputs = [
+    pytest-cov
+    pytestCheckHook
+    responses
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  meta = {
+    description = "Python API and utilities for Batfish";
+    homepage = "https://github.com/batfish/pybatfish";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7205f412d32..a87eacd7d8e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14436,6 +14436,8 @@ self: super: with self; {
 
   pybase64 = callPackage ../development/python-modules/pybase64 { };
 
+  pybatfish = callPackage ../development/python-modules/pybatfish { };
+
   pybbox = callPackage ../development/python-modules/pybbox { };
 
   pybcj = callPackage ../development/python-modules/pybcj { };
