From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ds-xbom-lib: init at 6.0.0b3
Date: Thu, 31 Jul 2025 02:15:46 +0000
Message-ID: <429732.patch.08720b03c5fe@nixpkgs.nixlore.dev>
In-Reply-To: <429732@nixpkgs.nixlore.dev>
References: <429732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429732/commits/08720b03c5fe93162912dd4e7f282e3875b100c5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/ds-xbom-lib/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/ds-xbom-lib/default.nix

diff --git a/pkgs/development/python-modules/ds-xbom-lib/default.nix b/pkgs/development/python-modules/ds-xbom-lib/default.nix
new file mode 100644
index 000000000000..cc1e7a5ae6af
--- /dev/null
+++ b/pkgs/development/python-modules/ds-xbom-lib/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ds-xbom-lib";
+  version = "6.0.0b3";
+  pyproject = true;
+
+  # pypi because library is embedded into another project's repo
+  src = fetchPypi {
+    inherit version;
+    pname = "ds_xbom_lib";
+    hash = "sha256-/L0AFAuIDzbyXwpg0bigy2AR4GT0RSdXrjPAEbEO7cI=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "xbom_lib" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "xBOM library for owasp depscan";
+    homepage = "https://pypi.org/project/ds-xbom-lib/";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38a9d405f8cc..0fba4348671f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4352,6 +4352,8 @@ self: super: with self; {
 
   ds-store = callPackage ../development/python-modules/ds-store { };
 
+  ds-xbom-lib = callPackage ../development/python-modules/ds-xbom-lib { };
+
   ds4drv = callPackage ../development/python-modules/ds4drv { };
 
   dscribe = callPackage ../development/python-modules/dscribe { };
