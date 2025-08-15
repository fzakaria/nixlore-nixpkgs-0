From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slh-dsa: init at 0.1.3
Date: Fri, 15 Aug 2025 11:44:31 +0000
Message-ID: <433971.patch.2cce7033c3c0@nixpkgs.nixlore.dev>
In-Reply-To: <433971@nixpkgs.nixlore.dev>
References: <433971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433971/commits/2cce7033c3c002c3a9ee0205995cb6aae6b8050f
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slh-dsa/default.nix        | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/slh-dsa/default.nix

diff --git a/pkgs/development/python-modules/slh-dsa/default.nix b/pkgs/development/python-modules/slh-dsa/default.nix
new file mode 100644
index 000000000000..5b01189f93d0
--- /dev/null
+++ b/pkgs/development/python-modules/slh-dsa/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pdm-backend,
+}:
+
+buildPythonPackage rec {
+  pname = "slh-dsa";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "slh_dsa";
+    inherit version;
+    hash = "sha256-0OtjlI/w3F0OWu+fsQI9M3lIQY0Nx48YbvoGcQ0AJ1Y=";
+  };
+
+  build-system = [ pdm-backend ];
+
+  pythonImportsCheck = [ "slhdsa" ];
+
+  meta = with lib; {
+    description = "Pure Python implementation of the SLH-DSA algorithm";
+    homepage = "https://github.com/colinxu2020/slhdsa";
+    license = licenses.mit;
+    maintainers = with maintainers; [ prusnak ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b93f78a9ac72..f12bff06c4d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16646,6 +16646,8 @@ self: super: with self; {
     }
   );
 
+  slh-dsa = callPackage ../development/python-modules/slh-dsa { };
+
   slicedimage = callPackage ../development/python-modules/slicedimage { };
 
   slicer = callPackage ../development/python-modules/slicer { };
