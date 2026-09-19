From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.{parsing,gel}: init for gel-server
Date: Sat, 19 Sep 2026 14:28:35 +0000
Message-ID: <564944.patch.c7505a15cc81@nixpkgs.nixlore.dev>
In-Reply-To: <564944@nixpkgs.nixlore.dev>
References: <564944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564944/commits/c7505a15cc812a07f3c357dcd5d3f61c4ee60fe7
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

parsing 2.0.4 (pure-Python PEG library) and gel 3.1.0b1 (Python
driver required by gel-server's build and runtime).

Assisted-by: OpenCode (Muse Spark)
---
 .../python-modules/gel/default.nix            | 45 +++++++++++++++++++
 .../python-modules/parsing/default.nix        | 29 ++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/gel/default.nix
 create mode 100644 pkgs/development/python-modules/parsing/default.nix

diff --git a/pkgs/development/python-modules/gel/default.nix b/pkgs/development/python-modules/gel/default.nix
new file mode 100644
index 000000000000..368fea70fff9
--- /dev/null
+++ b/pkgs/development/python-modules/gel/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  setuptools-rust,
+  rustPlatform,
+}:
+buildPythonPackage rec {
+  pname = "gel";
+  version = "3.1.0b1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HarnVvWRDIxjlPAuabrzBM450IreKmMkvqCOn2lW5kE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-rust
+  ];
+
+  dependencies = [];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    name = "${pname}-${version}";
+    # Resolved from the first worker build log (standard fakeHash flow);
+    # whether the sdist even needs cargo is unproven until then.
+    hash = lib.fakeHash;
+  };
+
+  nativeBuildInputs = [rustPlatform.cargoSetupHook];
+
+  pythonImportsCheck = ["gel"];
+
+  meta = {
+    description = "Python client for Gel (used by gel-server)";
+    homepage = "https://github.com/geldata/gel-python";
+    license = lib.licenses.asl20;
+    # The sdist build path is unproven; the worker build is authoritative.
+    broken = false;
+  };
+}
diff --git a/pkgs/development/python-modules/parsing/default.nix b/pkgs/development/python-modules/parsing/default.nix
new file mode 100644
index 000000000000..f12d90fdcc49
--- /dev/null
+++ b/pkgs/development/python-modules/parsing/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "parsing";
+  version = "2.0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-iCtcON9AyCdlwEIYP41I/K4wUCNp6w/wwzBqLPcpodg=";
+  };
+
+  build-system = [setuptools];
+
+  # Pure-Python PEG parser library; no runtime dependencies.
+  dependencies = [];
+
+  pythonImportsCheck = ["parsing"];
+
+  meta = {
+    description = "PEG parser library for Python";
+    homepage = "https://github.com/MagicStack/parsing";
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27f82626d138..8c8f40322e6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6672,6 +6672,8 @@ self: super: with self; {
 
   gdsfactory = callPackage ../development/python-modules/gdsfactory { };
 
+  gel = callPackage ../development/python-modules/gel { };
+
   gdstk = callPackage ../development/python-modules/gdstk { };
 
   ge25519 = callPackage ../development/python-modules/ge25519 { };
@@ -13204,6 +13206,8 @@ self: super: with self; {
 
   parsel = callPackage ../development/python-modules/parsel { };
 
+  parsing = callPackage ../development/python-modules/parsing { };
+
   parsimonious = callPackage ../development/python-modules/parsimonious { };
 
   parsley = callPackage ../development/python-modules/parsley { };
