From: "Peter Lehmann" <xgwq@xnee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.peeringdb: init at 2.3.0
Date: Sat, 20 Sep 2025 14:44:27 +0000
Message-ID: <444659.patch.54b351c6ec40@nixpkgs.nixlore.dev>
In-Reply-To: <444659@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659/commits/54b351c6ec40e3fbf29be8d27523cd7d2ca0172d
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/peeringdb-py/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/peeringdb-py/default.nix

diff --git a/pkgs/development/python-modules/peeringdb-py/default.nix b/pkgs/development/python-modules/peeringdb-py/default.nix
new file mode 100644
index 000000000000..adf18e9e8ebc
--- /dev/null
+++ b/pkgs/development/python-modules/peeringdb-py/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python,
+  fetchPypi,
+}:
+
+python.pkgs.buildPythonPackage rec {
+  pname = "peeringdb";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version pname;
+    hash = "sha256-CsK7CyV1K0Av6pNeHgOnn4fHJylEeZZbynBaw48Y31o=";
+  };
+
+  build-system = [
+    python.pkgs.hatchling
+  ];
+
+  dependencies = with python.pkgs; [
+    confu
+    httpx
+    munge
+    pyyaml
+    twentyc-rpc
+    django
+    django-countries
+    django-peeringdb
+  ];
+
+  pythonImportsCheck = [
+    "peeringdb"
+  ];
+
+  meta = {
+    description = "PeeringDB Django models";
+    homepage = "https://pypi.org/project/peeringdb/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ xgwq ];
+    mainProgram = "peeringdb";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 05b04eab4c30..d3b15b433555 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11605,6 +11605,8 @@ self: super: with self; {
 
   peco = callPackage ../development/python-modules/peco { };
 
+  peeringdb-py = callPackage ../development/python-modules/peeringdb-py { };
+
   peewee = callPackage ../development/python-modules/peewee { };
 
   peewee-migrate = callPackage ../development/python-modules/peewee-migrate { };
