From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.autodocsumm: init at 0.2.14
Date: Fri, 21 Nov 2025 18:06:00 +0000
Message-ID: <463822.patch.de00cd00a68b@nixpkgs.nixlore.dev>
In-Reply-To: <463822@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822/commits/de00cd00a68b62bab5e0027953b2c37d89b8381a
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autodocsumm/default.nix    | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/autodocsumm/default.nix

diff --git a/pkgs/development/python-modules/autodocsumm/default.nix b/pkgs/development/python-modules/autodocsumm/default.nix
new file mode 100644
index 000000000000..0b576f6bc422
--- /dev/null
+++ b/pkgs/development/python-modules/autodocsumm/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  versioneer,
+  sphinx,
+  lib,
+}:
+buildPythonPackage rec {
+  pname = "autodocsumm";
+  version = "0.2.14";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "autodocsumm";
+    hash = "sha256-KDmp1PrMPE7M0wbAhpVUCREEK0bur83DID5tC6tAvHc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    versioneer
+    sphinx
+  ];
+
+  pythonImportsCheck = [ "autodocsumm" ];
+
+  meta = {
+    description = "Extended sphinx autodoc including automatic autosummaries";
+    homepage = "https://github.com/Chilipp/autodocsumm";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4a9f53b0cde..c236dae77d52 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1180,6 +1180,8 @@ self: super: with self; {
 
   autocommand = callPackage ../development/python-modules/autocommand { };
 
+  autodocsumm = callPackage ../development/python-modules/autodocsumm { };
+
   autofaiss = callPackage ../development/python-modules/autofaiss { };
 
   autoflake = callPackage ../development/python-modules/autoflake { };
