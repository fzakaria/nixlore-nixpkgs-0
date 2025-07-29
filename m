From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.ds-reporting-lib: init at 6.0.0b3
Date: Tue, 29 Jul 2025 01:37:24 +0000
Message-ID: <429238.patch.809f7dd59eec@nixpkgs.nixlore.dev>
In-Reply-To: <429238@nixpkgs.nixlore.dev>
References: <429238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429238/commits/809f7dd59eec2454057c83e42a69fe754fb295dd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ds-reporting-lib/default.nix              | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/ds-reporting-lib/default.nix

diff --git a/pkgs/development/python-modules/ds-reporting-lib/default.nix b/pkgs/development/python-modules/ds-reporting-lib/default.nix
new file mode 100644
index 000000000000..26697a6033ae
--- /dev/null
+++ b/pkgs/development/python-modules/ds-reporting-lib/default.nix
@@ -0,0 +1,34 @@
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
+    teams = [ lib.teams.ngi ];
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e19afd3ed358..12af7ed30324 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4354,6 +4354,8 @@ self: super: with self; {
 
   ds-store = callPackage ../development/python-modules/ds-store { };
 
+  ds-reporting-lib = callPackage ../development/python-modules/ds-reporting-lib { };
+
   ds-xbom-lib = callPackage ../development/python-modules/ds-xbom-lib { };
 
   ds4drv = callPackage ../development/python-modules/ds4drv { };
