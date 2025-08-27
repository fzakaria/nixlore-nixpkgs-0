From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.solaredge-local: init at 0.2.3
Date: Wed, 27 Aug 2025 04:05:18 +0000
Message-ID: <437379.patch.026ef90c2f6f@nixpkgs.nixlore.dev>
In-Reply-To: <437379@nixpkgs.nixlore.dev>
References: <437379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437379/commits/026ef90c2f6f26b6905413f7f11c5b5dd693bd6a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../solaredge-local/default.nix               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/solaredge-local/default.nix

diff --git a/pkgs/development/python-modules/solaredge-local/default.nix b/pkgs/development/python-modules/solaredge-local/default.nix
new file mode 100644
index 000000000000..b778482ae5ad
--- /dev/null
+++ b/pkgs/development/python-modules/solaredge-local/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  uplink,
+  uplink-protobuf,
+}:
+
+buildPythonPackage rec {
+  pname = "solaredge-local";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "solaredge_local";
+    inherit version;
+    hash = "sha256-tGUr4zlMdyJqRyFAs7INiH5rJYPmu7qoaImg4dzW5rk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    uplink
+    uplink-protobuf
+  ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "solaredge_local" ];
+
+  meta = {
+    description = "API wrapper to communicate locally with SolarEdge Inverters";
+    homepage = "https://github.com/drobtravels/solaredge-local";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1084a8a5868c..19bfe17e7685 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16920,6 +16920,8 @@ self: super: with self; {
 
   softlayer = callPackage ../development/python-modules/softlayer { };
 
+  solaredge-local = callPackage ../development/python-modules/solaredge-local { };
+
   solarlog-cli = callPackage ../development/python-modules/solarlog-cli { };
 
   solax = callPackage ../development/python-modules/solax { };
