From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.syrupy: fix pytest 9.2 compat for pytest extension
Date: Tue, 17 Nov 2026 09:43:05 +0000
Message-ID: <589427.patch.e077669788b4@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/e077669788b4c322a41a2d4e8570c16279e88dd0
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/syrupy/default.nix            |  4 ++++
 .../syrupy/pytest-9.2-compat.patch               | 16 ++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/syrupy/pytest-9.2-compat.patch

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index d9ff97878d31..7c3464dfb782 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -22,6 +22,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-+WuG0UDxbAIVci+/IfRqvKr4YM3ewzvEAtk6PEiBcpw=";
   };
 
+  patches = [
+    ./pytest-9.2-compat.patch
+  ];
+
   build-system = [ hatchling ];
 
   buildInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/syrupy/pytest-9.2-compat.patch b/pkgs/development/python-modules/syrupy/pytest-9.2-compat.patch
new file mode 100644
index 000000000000..01feac34846b
--- /dev/null
+++ b/pkgs/development/python-modules/syrupy/pytest-9.2-compat.patch
@@ -0,0 +1,16 @@
+diff --git a/tests/integration/test_pytest_extension.py b/tests/integration/test_pytest_extension.py
+index e2469ac..d211169 100644
+--- a/tests/integration/test_pytest_extension.py
++++ b/tests/integration/test_pytest_extension.py
+@@ -5,7 +5,10 @@ def test_ignores_non_function_nodes(testdir, plugin_args):
+         class CustomItem(pytest.Item):
+             def __init__(self, name, **kwargs):
+                 super().__init__(name, **kwargs)
+-                self._nodeid += "::CUSTOM"
++
++            @property
++            def nodeid(self):
++                return super().nodeid + "::CUSTOM"
+ 
+             def runtest(self):
+                 pass
