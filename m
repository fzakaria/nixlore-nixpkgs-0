From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dishka: init at 1.10.1
Date: Tue, 01 Sep 2026 12:12:45 +0000
Message-ID: <558771.patch.03c7cbf838e0@nixpkgs.nixlore.dev>
In-Reply-To: <558771@nixpkgs.nixlore.dev>
References: <558771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558771/commits/03c7cbf838e0e7b9adb74a4ccc11e9b9dc43a8c6
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dishka/default.nix         | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/dishka/default.nix

diff --git a/pkgs/development/python-modules/dishka/default.nix b/pkgs/development/python-modules/dishka/default.nix
new file mode 100644
index 000000000000..f6c801ecf1fa
--- /dev/null
+++ b/pkgs/development/python-modules/dishka/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  setuptools-scm,
+  exceptiongroup,
+  pytest-asyncio,
+  pytest-cov,
+  pytest-repeat,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dishka";
+  version = "1.10.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "reagento";
+    repo = "dishka";
+    tag = finalAttrs.version;
+    hash = "sha256-HW0n4XgiCNzWaiql6ZKJ5ido/7wGWTYwpd38+EjYXsA=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools==80.9.0"' '"setuptools"' \
+      --replace-fail '"setuptools-scm[simple]==9.2.0"' '"setuptools-scm[simple]"'
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = lib.optionals (pythonOlder "3.11") [ exceptiongroup ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov
+    pytest-repeat
+    pytestCheckHook
+  ];
+
+  # Other tests/integrations/* need extra frameworks like fastapi and celery
+  enabledTestPaths = [
+    "tests/integrations/base"
+    "tests/unit"
+  ];
+
+  pythonImportsCheck = [ "dishka" ];
+
+  meta = {
+    description = "Cute DI framework with scopes and agreeable API";
+    homepage = "https://dishka.readthedocs.io/en/stable/";
+    changelog = "https://github.com/reagento/dishka/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aaravrav ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f1e98da4130..88a87556a093 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4412,6 +4412,8 @@ self: super: with self; {
 
   discum = callPackage ../development/python-modules/discum { };
 
+  dishka = callPackage ../development/python-modules/dishka { };
+
   diskcache = callPackage ../development/python-modules/diskcache { };
 
   diskcache-stubs = callPackage ../development/python-modules/diskcache-stubs { };
