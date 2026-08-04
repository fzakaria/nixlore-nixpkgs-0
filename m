From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocinferno: init at 0.6.2-unstable-2026-08-03
Date: Tue, 04 Aug 2026 22:38:41 +0000
Message-ID: <549324.patch.fb329d149bd5@nixpkgs.nixlore.dev>
In-Reply-To: <549324@nixpkgs.nixlore.dev>
References: <549324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549324/commits/fb329d149bd50e1a1d112518399c47ab741ac7ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for enumeration/download/graphical analysis of OCI content

https://github.com/NetSPI/OCInferno
---
 pkgs/by-name/oc/ocinferno/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/oc/ocinferno/package.nix

diff --git a/pkgs/by-name/oc/ocinferno/package.nix b/pkgs/by-name/oc/ocinferno/package.nix
new file mode 100644
index 000000000000..beaa2da565cf
--- /dev/null
+++ b/pkgs/by-name/oc/ocinferno/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ocinferno";
+  version = "0.6.2-unstable-2026-08-03";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NetSPI";
+    repo = "OCInferno";
+    # https://github.com/NetSPI/OCInferno/issues/30
+    rev = "3cb32c783ad3a39ffc378005db8f0b30bb967be6";
+    hash = "sha256-dOemOE3+FOMQxQ7yseBbPjSLCoHQxl/3t7Y6mFfC3yI=";
+  };
+
+  pythonRelaxDeps = [ "oci" ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    oci
+    oci-lexer-parser
+    pandas
+    prettytable
+    requests
+    xlsxwriter
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ocinferno" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for enumeration/download/graphical analysis of OCI content";
+    homepage = "https://github.com/NetSPI/OCInferno";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ocinferno";
+  };
+})
