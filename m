From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mermaid-py: init
Date: Thu, 24 Sep 2026 09:41:10 +0000
Message-ID: <566455.patch.2061de702caf@nixpkgs.nixlore.dev>
In-Reply-To: <566455@nixpkgs.nixlore.dev>
References: <566455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566455/commits/2061de702cafd024e1a9c83b6e42cee7e60808ef
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mermaid-py/default.nix     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/mermaid-py/default.nix

diff --git a/pkgs/development/python-modules/mermaid-py/default.nix b/pkgs/development/python-modules/mermaid-py/default.nix
new file mode 100644
index 000000000000..ee9f2c4c7675
--- /dev/null
+++ b/pkgs/development/python-modules/mermaid-py/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mermaid-py";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ouhammmourachid";
+    repo = "mermaid-py";
+    tag = "v${version}";
+    hash = "sha256-QaIX8MLIKlVHGOU3xzvWNVEPoK6Lp3xkRni91PCik1U=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # These make real network requests to the mermaid.ink rendering API
+    "tests/test_mermaid.py"
+    "tests/test_malayalam.py"
+  ];
+
+  pythonImportsCheck = [ "mermaid" ];
+
+  meta = {
+    description = "Python interface for the mermaid-js library, simplified for diagram creation";
+    homepage = "https://github.com/ouhammmourachid/mermaid-py";
+    changelog = "https://github.com/ouhammmourachid/mermaid-py/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ giomf ];
+  };
+}
