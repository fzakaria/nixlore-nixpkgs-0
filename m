From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pubchempy: init at 1.0.5
Date: Mon, 13 Apr 2026 17:06:37 +0000
Message-ID: <509629.patch.50d709269f0e@nixpkgs.nixlore.dev>
In-Reply-To: <509629@nixpkgs.nixlore.dev>
References: <509629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509629/commits/50d709269f0eda1b669e37265551cfc60fcbbb9f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pubchempy/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pubchempy/default.nix

diff --git a/pkgs/development/python-modules/pubchempy/default.nix b/pkgs/development/python-modules/pubchempy/default.nix
new file mode 100644
index 000000000000..e42758c626bd
--- /dev/null
+++ b/pkgs/development/python-modules/pubchempy/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  certifi,
+  fetchPypi,
+  lib,
+  pandas,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pubchempy";
+  version = "1.0.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-CPCyqCpcql1h4Uk11lXaVUYC17Vob+Zhq1hMiC//9iM=";
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    pandas = [ pandas ];
+    ssl = [ certifi ];
+  };
+
+  # All tests require network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "pubchempy" ];
+
+  meta = {
+    changelog = "https://github.com/mcs07/PubChemPy/releases/tag/v${finalAttrs.version}";
+    description = "Python wrapper for the PubChem PUG REST API";
+    homepage = "https://docs.pubchempy.org";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hythera ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index edda4a85e58f..20e3101c67bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12997,6 +12997,8 @@ self: super: with self; {
 
   ptyprocess = callPackage ../development/python-modules/ptyprocess { };
 
+  pubchempy = callPackage ../development/python-modules/pubchempy { };
+
   publicsuffix2 = callPackage ../development/python-modules/publicsuffix2 { };
 
   publicsuffixlist = callPackage ../development/python-modules/publicsuffixlist { };
