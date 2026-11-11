From: "Jagteshver Singh" <85994817+JS-CodeGamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.genguardx: init at 2026.11.11
Date: Wed, 11 Nov 2026 09:57:42 +0000
Message-ID: <586658.patch.38bf85f0f67c@nixpkgs.nixlore.dev>
In-Reply-To: <586658@nixpkgs.nixlore.dev>
References: <586658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586658/commits/38bf85f0f67c4df979596f09ab870b9fea7ad3df
X-GitHub-Login: JS-CodeGamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/genguardx/default.nix      | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/genguardx/default.nix

diff --git a/pkgs/development/python-modules/genguardx/default.nix b/pkgs/development/python-modules/genguardx/default.nix
new file mode 100644
index 000000000000..c1369e7f7395
--- /dev/null
+++ b/pkgs/development/python-modules/genguardx/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # dependencies
+  databricks-sql-connector,
+  duckdb,
+  httpx2,
+  numpy,
+  pandas,
+  plotly,
+  pyarrow,
+  pydantic,
+  python-dateutil,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "genguardx";
+  version = "2026.11.11";
+  format = "wheel";
+
+  # The source repository is private; PyPI publishes only a wheel.
+  src = fetchPypi {
+    inherit pname version format;
+    dist = "py3";
+    python = "py3";
+    hash = "sha256-1TSaEEBlBa/3LN822uCVsIyh9G7LdEtcN8bhwyzZrZc=";
+  };
+
+  # The release pins duckdb>=2,<3; nixpkgs has 1.5.
+  pythonRelaxDeps = [ "duckdb" ];
+
+  dependencies = [
+    databricks-sql-connector
+    duckdb
+    httpx2
+    numpy
+    pandas
+    plotly
+    pyarrow
+    pydantic
+    python-dateutil
+    typing-extensions
+  ];
+
+  # The wheel ships no tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "genguardx" ];
+
+  meta = {
+    description = "Python SDK and command line for the GenGuardX platform";
+    homepage = "https://genguardx.ai";
+    changelog = "https://pypi.org/project/genguardx/${version}/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ js-codegamer ];
+    mainProgram = "ggx";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7be755c05e25..2f7a8bed0ef9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6794,6 +6794,8 @@ self: super: with self; {
 
   generic = callPackage ../development/python-modules/generic { };
 
+  genguardx = callPackage ../development/python-modules/genguardx { };
+
   genie-partner-sdk = callPackage ../development/python-modules/genie-partner-sdk { };
 
   geniushub-client = callPackage ../development/python-modules/geniushub-client { };
