From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ds-reporting-lib: init at 6.0.0b3
Date: Thu, 31 Jul 2025 02:17:38 +0000
Message-ID: <429733.patch.16095c7b7dd9@nixpkgs.nixlore.dev>
In-Reply-To: <429733@nixpkgs.nixlore.dev>
References: <429733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429733/commits/16095c7b7dd91a943b8ec2e967770919b34c1835
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ds-reporting-lib/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/ds-reporting-lib/default.nix

diff --git a/pkgs/development/python-modules/ds-reporting-lib/default.nix b/pkgs/development/python-modules/ds-reporting-lib/default.nix
new file mode 100644
index 000000000000..62712498a7d7
--- /dev/null
+++ b/pkgs/development/python-modules/ds-reporting-lib/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ds-reporting-lib";
+  version = "6.0.0b3";
+  pyproject = true;
+
+  # pypi because library is embedded into another project's repo
+  src = fetchPypi {
+    inherit version;
+    pname = "ds_reporting_lib";
+    hash = "sha256-0C/UgAM7VIWEjuRq1ZCTL5CjJ6OK+0/Yw+AN4j7jj6E=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "reporting_lib" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "Reporting library for owasp depscan";
+    homepage = "https://pypi.org/project/ds-reporting-lib/";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38a9d405f8cc..888c4cdc8097 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4350,6 +4350,8 @@ self: super: with self; {
 
   dropmqttapi = callPackage ../development/python-modules/dropmqttapi { };
 
+  ds-reporting-lib = callPackage ../development/python-modules/ds-reporting-lib { };
+
   ds-store = callPackage ../development/python-modules/ds-store { };
 
   ds4drv = callPackage ../development/python-modules/ds4drv { };
