From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-blockchain-api: init at 0.0.2
Date: Mon, 11 Aug 2025 05:56:52 +0000
Message-ID: <432709.patch.af92342df56a@nixpkgs.nixlore.dev>
In-Reply-To: <432709@nixpkgs.nixlore.dev>
References: <432709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432709/commits/af92342df56a2bb14308eab86ea9f940f165db8f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-blockchain-api/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-blockchain-api/default.nix

diff --git a/pkgs/development/python-modules/python-blockchain-api/default.nix b/pkgs/development/python-modules/python-blockchain-api/default.nix
new file mode 100644
index 000000000000..8f966a7354f5
--- /dev/null
+++ b/pkgs/development/python-modules/python-blockchain-api/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "python-blockchain-api";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-JC/FWkSq+Rc/XX39RQgLBnlncuRRumFNArODNJDzAHw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  pythonImportsCheck = [ "pyblockchain" ];
+
+  # Package has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Python API for interacting with blockchain.info";
+    homepage = "https://github.com/nkgilley/python-blockchain-api";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39a62538ad78..03592863684b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14479,6 +14479,8 @@ self: super: with self; {
 
   python-bitcoinlib = callPackage ../development/python-modules/python-bitcoinlib { };
 
+  python-blockchain-api = callPackage ../development/python-modules/python-blockchain-api { };
+
   python-box = callPackage ../development/python-modules/python-box { };
 
   python-bring-api = callPackage ../development/python-modules/python-bring-api { };
