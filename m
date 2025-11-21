From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.sphinxcontrib-mermaid: init at 1.0.0
Date: Fri, 21 Nov 2025 18:05:58 +0000
Message-ID: <463822.patch.1c85f79bc278@nixpkgs.nixlore.dev>
In-Reply-To: <463822@nixpkgs.nixlore.dev>
References: <463822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463822/commits/1c85f79bc278e22455bc9d4f7047ec3f3d8f1670
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-mermaid/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
new file mode 100644
index 000000000000..3cd42a0b9ebb
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  sphinx,
+  pyyaml,
+  rst2pdf,
+  lib,
+}:
+buildPythonPackage rec {
+  pname = "sphinxcontrib-mermaid";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "sphinxcontrib_mermaid";
+    hash = "sha256-Loq2fT4eKBZmP5NH0Cao3uSoWKzdStMt0cgIiT24gUY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    sphinx
+    pyyaml
+    rst2pdf
+  ];
+
+  pythonImportsCheck = [ "sphinxcontrib.mermaid" ];
+
+  meta = {
+    description = "Mermaid diagrams in yours sphinx powered docs";
+    homepage = "https://github.com/mgaitan/sphinxcontrib-mermaid";
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99063ca44ce4..2ebb31fc32b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17627,6 +17627,8 @@ self: super: with self; {
 
   sphinxcontrib-log-cabinet = callPackage ../development/python-modules/sphinxcontrib-log-cabinet { };
 
+  sphinxcontrib-mermaid = callPackage ../development/python-modules/sphinxcontrib-mermaid { };
+
   sphinxcontrib-moderncmakedomain =
     callPackage ../development/python-modules/sphinxcontrib-moderncmakedomain
       { };
