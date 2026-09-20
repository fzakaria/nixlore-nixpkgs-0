From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.{beancount-data,pgcopy,beancount-exporter}: init
Date: Sun, 20 Sep 2026 23:09:23 +0000
Message-ID: <565366.patch.b346dc17ee97@nixpkgs.nixlore.dev>
In-Reply-To: <565366@nixpkgs.nixlore.dev>
References: <565366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565366/commits/b346dc17ee97a53cd2c679e1fed6b1e77798ef86
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beancount-data: init at 3.0.2
pgcopy: init at 1.6.2
beancount-exporter: init at 3.0.1

Needed by python3Packages.beanhub-cli 3.3.1.

Assisted-by: Cursor Grok 4.6
Co-authored-by: Cursor <cursoragent@cursor.com>
---
 .../python-modules/beancount-data/default.nix | 34 +++++++++++
 .../beancount-exporter/default.nix            | 57 +++++++++++++++++++
 .../python-modules/pgcopy/default.nix         | 41 +++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++
 4 files changed, 138 insertions(+)
 create mode 100644 pkgs/development/python-modules/beancount-data/default.nix
 create mode 100644 pkgs/development/python-modules/beancount-exporter/default.nix
 create mode 100644 pkgs/development/python-modules/pgcopy/default.nix

diff --git a/pkgs/development/python-modules/beancount-data/default.nix b/pkgs/development/python-modules/beancount-data/default.nix
new file mode 100644
index 000000000000..59c76cd10403
--- /dev/null
+++ b/pkgs/development/python-modules/beancount-data/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pydantic,
+}:
+
+buildPythonPackage rec {
+  pname = "beancount-data";
+  version = "3.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LaunchPlatform";
+    repo = "beancount-data";
+    tag = version;
+    hash = "sha256-X/TeL1+hwZRDsqg3RMCfq3WASM1fScU+odFwcaOzgXs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ pydantic ];
+
+  pythonImportsCheck = [ "beancount_data" ];
+
+  meta = {
+    description = "Pydantic data models for exporting Beancount data";
+    homepage = "https://github.com/LaunchPlatform/beancount-data";
+    changelog = "https://github.com/LaunchPlatform/beancount-data/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fangpen ];
+  };
+}
diff --git a/pkgs/development/python-modules/beancount-exporter/default.nix b/pkgs/development/python-modules/beancount-exporter/default.nix
new file mode 100644
index 000000000000..55ee09808644
--- /dev/null
+++ b/pkgs/development/python-modules/beancount-exporter/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  beancount_2,
+  beancount-data,
+  click,
+  orjson,
+  pgcopy,
+  poetry-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "beancount-exporter";
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LaunchPlatform";
+    repo = "beancount-exporter";
+    tag = version;
+    hash = "sha256-n2sNFOl5o16UWCrfwi2yv/amCTswoniY6xR4jPO76/w=";
+  };
+
+  build-system = [ poetry-core ];
+
+  # Upstream depends on LaunchPlatform/pgcopy-standalone, a fork of pgcopy 1.6.0.
+  # nixpkgs packages altaurog/pgcopy instead, which provides the same `pgcopy` module.
+  pythonRemoveDeps = [ "pgcopy-standalone" ];
+
+  dependencies = [
+    beancount_2
+    beancount-data
+    click
+    orjson
+    pgcopy
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Requires a running PostgreSQL instance
+    "tests/test_pgcopy.py"
+    "tests/db"
+  ];
+
+  pythonImportsCheck = [ "beancount_exporter" ];
+
+  meta = {
+    description = "Command line tool for exporting Beancount data as JSON";
+    homepage = "https://github.com/LaunchPlatform/beancount-exporter";
+    changelog = "https://github.com/LaunchPlatform/beancount-exporter/releases/tag/${src.tag}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fangpen ];
+  };
+}
diff --git a/pkgs/development/python-modules/pgcopy/default.nix b/pkgs/development/python-modules/pgcopy/default.nix
new file mode 100644
index 000000000000..032be6630ff4
--- /dev/null
+++ b/pkgs/development/python-modules/pgcopy/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  psycopg2,
+  pytz,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pgcopy";
+  version = "1.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "altaurog";
+    repo = "pgcopy";
+    tag = version;
+    hash = "sha256-MvPWv5Xrb7tK9hyXaxoc7a5T/H91RUVIDeeWzCyhV6A=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    psycopg2
+    pytz
+  ];
+
+  # Tests require a running PostgreSQL instance
+  doCheck = false;
+
+  pythonImportsCheck = [ "pgcopy" ];
+
+  meta = {
+    description = "Fast data loading into PostgreSQL with binary COPY";
+    homepage = "https://github.com/altaurog/pgcopy";
+    changelog = "https://github.com/altaurog/pgcopy/blob/${src.tag}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fangpen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51f2712c3ab9..a4bca624b3ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2285,8 +2285,12 @@ self: super: with self; {
 
   beancount-black = callPackage ../development/python-modules/beancount-black { };
 
+  beancount-data = callPackage ../development/python-modules/beancount-data { };
+
   beancount-docverif = callPackage ../development/python-modules/beancount-docverif { };
 
+  beancount-exporter = callPackage ../development/python-modules/beancount-exporter { };
+
   beancount-parser = callPackage ../development/python-modules/beancount-parser { };
 
   beancount-periodic = callPackage ../development/python-modules/beancount-periodic { };
@@ -13455,6 +13459,8 @@ self: super: with self; {
 
   pgcli = callPackage ../development/python-modules/pgcli { };
 
+  pgcopy = callPackage ../development/python-modules/pgcopy { };
+
   pglast = callPackage ../development/python-modules/pglast { };
 
   pglive = callPackage ../development/python-modules/pglive { };
