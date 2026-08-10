From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.blockchain: init at 1.4.4
Date: Mon, 10 Aug 2026 04:29:06 +0000
Message-ID: <551002.patch.2ac639dda1dd@nixpkgs.nixlore.dev>
In-Reply-To: <551002@nixpkgs.nixlore.dev>
References: <551002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551002/commits/2ac639dda1dd330944cadd9cc4b4e8832d0806ba
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blockchain/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/blockchain/default.nix

diff --git a/pkgs/development/python-modules/blockchain/default.nix b/pkgs/development/python-modules/blockchain/default.nix
new file mode 100644
index 000000000000..77ee5fc554db
--- /dev/null
+++ b/pkgs/development/python-modules/blockchain/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "blockchain";
+  version = "1.4.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-26o+67b4G0JFAFc52oAsVxsJ+Y2X62ZSCv2V2cyv6+I=";
+  };
+
+  postPatch = ''
+    substituteInPlace blockchain/blockexplorer.py \
+      --replace-fail "from past.builtins import basestring" "basestring = str"
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [
+    "enum-compat"
+    "future"
+  ];
+
+  # Tests require network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "blockchain" ];
+
+  meta = {
+    description = "Blockchain API library (v1)";
+    homepage = "https://github.com/blockchain/api-v1-client-python";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd9289d69468..745bb6eec877 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2503,6 +2503,8 @@ self: super: with self; {
 
   blockbuster = callPackage ../development/python-modules/blockbuster { };
 
+  blockchain = callPackage ../development/python-modules/blockchain { };
+
   blockdiag = callPackage ../development/python-modules/blockdiag { };
 
   blockfrost-python = callPackage ../development/python-modules/blockfrost-python { };
