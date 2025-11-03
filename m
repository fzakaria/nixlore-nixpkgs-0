From: "Adam Cooper" <adam_cooper@alumni.brown.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sphinxcontrib-mermaid: init at 1.0.0
Date: Mon, 03 Nov 2025 00:12:27 +0000
Message-ID: <457940.patch.9a17cbd907f6@nixpkgs.nixlore.dev>
In-Reply-To: <457940@nixpkgs.nixlore.dev>
References: <457940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457940/commits/9a17cbd907f6cb91066a3e29280331a1fa638c41
X-GitHub-Login: adamecooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-mermaid/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
new file mode 100644
index 000000000000..882cb58d963c
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyyaml,
+  sphinx,
+  setuptools,
+  defusedxml,
+  myst-parser,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-mermaid";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mgaitan";
+    repo = "sphinxcontrib-mermaid";
+    rev = version;
+    hash = "sha256-OO2fbtB2qLjsIGjRJrBDDRn8dT9qowfU6i8qRBbDRTM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyyaml
+    sphinx
+  ];
+
+  optional-dependencies = {
+    test = [
+      defusedxml
+      myst-parser
+      sphinx
+    ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.test;
+
+  pythonImportsCheck = [ "sphinxcontrib.mermaid" ];
+
+  meta = {
+    description = "Mermaid diagrams in yours sphinx powered docs";
+    homepage = "https://github.com/mgaitan/sphinxcontrib-mermaid";
+    changelog = "https://github.com/mgaitan/sphinxcontrib-mermaid/blob/${src.rev}/CHANGELOG.rst";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ adamecooper ];
+    mainProgram = "sphinxcontrib-mermaid";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96b412d8e7a5..f64d6f76a947 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17491,6 +17491,8 @@ self: super: with self; {
 
   sphinxcontrib-log-cabinet = callPackage ../development/python-modules/sphinxcontrib-log-cabinet { };
 
+  sphinxcontrib-mermaid = callPackage ../development/python-modules/sphinxcontrib-mermaid { };
+
   sphinxcontrib-moderncmakedomain =
     callPackage ../development/python-modules/sphinxcontrib-moderncmakedomain
       { };
