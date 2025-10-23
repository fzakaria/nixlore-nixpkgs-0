From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coq-tools: init at 0.0.36
Date: Thu, 23 Oct 2025 21:31:19 +0000
Message-ID: <455032.patch.b68d2ff377d6@nixpkgs.nixlore.dev>
In-Reply-To: <455032@nixpkgs.nixlore.dev>
References: <455032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455032/commits/b68d2ff377d690d2b39ca09b948a74edbf14424c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coq-tools/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/coq-tools/default.nix

diff --git a/pkgs/development/python-modules/coq-tools/default.nix b/pkgs/development/python-modules/coq-tools/default.nix
new file mode 100644
index 000000000000..b4e1edbfedb0
--- /dev/null
+++ b/pkgs/development/python-modules/coq-tools/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "coq-tools";
+  version = "0.0.36";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "coq_tools";
+    inherit version;
+    hash = "sha256-lZ469FZ19Cy+LdC4ymU4wVWe7ZtPSbYlgmym/ouQSwk=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "coq_tools" ];
+
+  meta = {
+    description = "Tools for working with Coq proof assistant";
+    homepage = "https://pypi.org/project/coq-tools/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ siraben ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4481f6a38c4e..63b51c3f6fbb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3033,6 +3033,8 @@ self: super: with self; {
 
   copykitten = callPackage ../development/python-modules/copykitten { };
 
+  coq-tools = callPackage ../development/python-modules/coq-tools { };
+
   coqpit = callPackage ../development/python-modules/coqpit { };
 
   corallium = callPackage ../development/python-modules/corallium { };
