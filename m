From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.apiflask: init at 3.0.2
Date: Wed, 28 Jan 2026 14:22:14 +0000
Message-ID: <484746.patch.2911ca32f363@nixpkgs.nixlore.dev>
In-Reply-To: <484746@nixpkgs.nixlore.dev>
References: <484746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484746/commits/2911ca32f363b31129acc701fe20ac1027f4649a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lightweight Python web API framework

https://github.com/apiflask/apiflask
---
 .../python-modules/apiflask/default.nix       | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/apiflask/default.nix

diff --git a/pkgs/development/python-modules/apiflask/default.nix b/pkgs/development/python-modules/apiflask/default.nix
new file mode 100644
index 000000000000..d602fffc52b1
--- /dev/null
+++ b/pkgs/development/python-modules/apiflask/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  apispec,
+  asgiref,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flask-httpauth,
+  flask-marshmallow,
+  flask-sqlalchemy,
+  flask,
+  marshmallow,
+  marshmallow-dataclass,
+  openapi-spec-validator,
+  pydantic,
+  pytest-cov-stub,
+  pytestCheckHook,
+  python-dotenv,
+  pyyaml,
+  setuptools,
+  webargs,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "apiflask";
+  version = "3.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "apiflask";
+    repo = "apiflask";
+    tag = finalAttrs.version;
+    hash = "sha256-1nWA2PDgTG++AA0pJeGDiSQyRqLRGfDuzRwfDl8RKl0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    apispec
+    flask
+    flask-httpauth
+    flask-marshmallow
+    flask-sqlalchemy
+    marshmallow
+    marshmallow-dataclass
+    pydantic
+    webargs
+  ]
+  ++ pydantic.optional-dependencies.email;
+
+  optional-dependencies = {
+    async = [ asgiref ];
+    dotenv = [ python-dotenv ];
+    yaml = [ pyyaml ];
+  };
+
+  nativeCheckInputs = [
+    openapi-spec-validator
+    pytest-cov-stub
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pythonImportsCheck = [ "apiflask" ];
+
+  meta = {
+    description = "Lightweight Python web API framework";
+    homepage = "https://github.com/apiflask/apiflask";
+    changelog = "https://github.com/apiflask/apiflask/blob/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abd85a81e1d8..c95665f430a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -814,6 +814,8 @@ self: super: with self; {
 
   apeye-core = callPackage ../development/python-modules/apeye-core { };
 
+  apiflask = callPackage ../development/python-modules/apiflask { };
+
   apipkg = callPackage ../development/python-modules/apipkg { };
 
   apischema = callPackage ../development/python-modules/apischema { };
