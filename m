From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.pydantic-xml: init at 2.21.1
Date: Wed, 26 Aug 2026 12:39:56 +0000
Message-ID: <556725.patch.8b71260e1fb2@nixpkgs.nixlore.dev>
In-Reply-To: <556725@nixpkgs.nixlore.dev>
References: <556725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556725/commits/8b71260e1fb26ace399e252cafd22ebd8c0306ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python xml for humans

https://github.com/dapper91/pydantic-xml
---
 .../python-modules/pydantic-xml/default.nix   | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-xml/default.nix

diff --git a/pkgs/development/python-modules/pydantic-xml/default.nix b/pkgs/development/python-modules/pydantic-xml/default.nix
new file mode 100644
index 000000000000..dd782188cadf
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-xml/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lxml,
+  nix-update-script,
+  poetry-core,
+  pydantic-core,
+  pydantic,
+  pytestCheckHook,
+  xmldiff,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydantic-xml";
+  version = "2.21.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dapper91";
+    repo = "pydantic-xml";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yH42bXLw1CLgIrBnSkd8JQoafev71TnQlLf8Woa2cUY=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pydantic
+    pydantic-core
+  ];
+
+  optional-dependencies = {
+    lxml = [ lxml ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    xmldiff
+  ];
+
+  pythonImportsCheck = [ "pydantic_xml" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python xml for humans";
+    homepage = "https://github.com/dapper91/pydantic-xml";
+    changelog = "https://github.com/dapper91/pydantic-xml/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57c95dee3602..8754ca54bb20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14703,6 +14703,8 @@ self: super: with self; {
 
   pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
 
+  pydantic-xml = callPackage ../development/python-modules/pydantic-xml { };
+
   pydantic-zarr = callPackage ../development/python-modules/pydantic-zarr { };
 
   pydantic_1 = callPackage ../development/python-modules/pydantic/1.nix { };
