From: "ElrohirGT" <elrohirgt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.openeo: init at version 0.43.0
Date: Sat, 09 Aug 2025 05:53:19 +0000
Message-ID: <432186.patch.4ab266e87310@nixpkgs.nixlore.dev>
In-Reply-To: <432186@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186/commits/4ab266e87310020ccfc58714fe639b9715ac4951
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openeo/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/openeo/default.nix

diff --git a/pkgs/development/python-modules/openeo/default.nix b/pkgs/development/python-modules/openeo/default.nix
new file mode 100644
index 000000000000..c0f3267919c3
--- /dev/null
+++ b/pkgs/development/python-modules/openeo/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  # Build functions
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  pythonAtLeast,
+  # Python deps
+  requests,
+  urllib3,
+  shapely,
+  numpy,
+  pandas,
+  pystac,
+  deprecated,
+  xarray,
+}:
+buildPythonPackage rec {
+  pname = "openeo";
+  version = "0.43.0";
+  pyproject = true;
+  disabled = pythonAtLeast "3.13";
+
+  src = fetchFromGitHub {
+    owner = "Open-EO";
+    repo = "openeo-python-client";
+    tag = "v${version}";
+    hash = "sha256-zeUASaj1XbcH8NE2+AalH8Jc0tocwotKwJ5QAtrf0kE=";
+  };
+
+  pythonRelaxDeps = true;
+  build-system = [ setuptools ];
+  dependencies = [
+    requests
+    urllib3
+    shapely
+    numpy
+    pandas
+    pystac
+    deprecated
+    xarray
+  ];
+
+  meta = {
+    changelog = "https://github.com/Open-EO/openeo-python-client/releases/tag/${src.tag}";
+    description = "Python client API for OpenEO";
+    homepage = "https://open-eo.github.io/openeo-python-client/";
+    license = lib.licenses.apsl20;
+    maintainers = with lib.maintainers; [
+      elrohirgt
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 323b48f55023..06c3fa0073c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10790,6 +10790,8 @@ self: super: with self; {
     }
   );
 
+  openeo = callPackage ../development/python-modules/openeo { };
+
   openerz-api = callPackage ../development/python-modules/openerz-api { };
 
   openevsewifi = callPackage ../development/python-modules/openevsewifi { };
